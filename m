From: "nikamarisa" <nikamarisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_systemd:_`run0_--setenv=3DPATH`_doesn=E2=80=99t_actually_se?= =?utf-8?q?t_the_`PATH`_variable?=
Date: Tue, 26 May 2026 10:56:15 +0000
Message-ID: <420570.c4543670144@nixpkgs.nixlore.dev>
In-Reply-To: <420570@nixpkgs.nixlore.dev>
References: <420570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420570#issuecomment-4543670144
X-GitHub-Login: nikamarisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an interesting issue where multiple things happen: 
1) run0/systemd correctly sets the environment variables in the transient service unit.
2) Since run0 sets `PAMName=systemd-run0`, the systemd-run0 PAM service is invoked. This includes the `pam_env.so` module, which sets the variables defined in `config.environment.sessionVariables` and `config.environment.profileRelativeSessionVariables`, which includes `PATH`. This overrides the previous value of `PATH`.
3) If run0 is invoked without a command to run, it will run a login shell. In this case `PATH` will be once again overridden, since login shells will initialize the environment, including `PATH`, as well.

While one could remove `pam_env.so` from run0's PAM service, this wouldn't solve this issue if run0 starts a login shell. It would also cause new problems, in the case where you don't use `--setenv=PATH=...`, since every command that doesn't source `/etc/profile` (or equivalent) will have the service manager's default `PATH`.
This, in turn, will be as set in `config.systemd.settings.Manager.DefaultEnvironment`, falling back to `config.systemd.managerEnvironment`. If that isn't set, it should be the compiled in default, like `${config.systemd.package}/bin`. 

One can point run0's `pam_env.so` to a different environment file, which sets `PATH  DEFAULT="[...]"  OVERRIDE="${PATH}"`, thus preventing it from overriding an already set `PATH`. This requires setting `PATH=""` in `config.systemd.settings.Manager.DefaultEnvironment`, since otherwise it would always be set to the service manager's default. Modulo inheritance from PID1, this holds for all environment variables set by PAM.

This makes `PATH` override-able for everything but login shells, while still defaulting to PAM's `PATH` if one doesn't pass an override to `run0`.

In case of login shells, one might alias `run0` to `run0 --setenv=__NIXOS_SET_ENVIRONMENT_DONE=1`, or possible even in `config.systemd.settings.Manager.DefaultEnvironment`, but there may very well be side effects to both approaches.

I have however successfully tested the non-login shell case via `OVERRIDE=...` in run0's PAM rules, with the following configuration:

```nix
security.pam.services.systemd-run0.rules.session.env.settings.conffile = lib.mkForce "/etc/pam/run0_environment";

# adapted from nixos/modules/config/system-environment.nix
environment.etc."pam/run0_environment".text = let
  cfg = config.environment;
  suffixedVariables = lib.flip lib.mapAttrs cfg.profileRelativeSessionVariables (
    envVar: suffixes:
      lib.flip lib.concatMap cfg.profiles (profile: map (suffix: "${profile}${suffix}") suffixes)
  );
  replaceEnvVars = lib.replaceStrings ["$HOME" "$USER"] ["@{HOME}" "@{PAM_USER}"];
  pamVariable = n: v:
    ''${n}   DEFAULT="${lib.concatStringsSep ":" (map replaceEnvVars (lib.toList v))}"   OVERRIDE="''${${n}}"'';
  pamVariables = lib.concatStringsSep "\n" (
    lib.mapAttrsToList pamVariable (
      lib.zipAttrsWith (n: lib.concatLists) [
        {PATH = [config.security.wrapperDir];}
        (lib.mapAttrs (n: lib.toList) cfg.sessionVariables)
        suffixedVariables
      ]
    )
  );
in "${pamVariables}\n";

systemd.settings.Manager.DefaultEnvironment = "PATH=\"\"";
```
