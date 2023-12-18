From: "crabdancing" <crabdancing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Improve NixOS error messages for systemd.services config
Date: Mon, 18 Dec 2023 23:38:04 +0000
Message-ID: <275296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275296
X-GitHub-Login: crabdancing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Trying to make a systemd oneshot remain after exit, results in strange build errors:
```
       error: A definition for option `systemd.services.helloWorld.serviceConfig' is not of type `attribute set of (systemd option)'. Definition values:
       - In `/nix/store/7fkwd086mmlkpmsk1xyn23h4rlak8qrz-source/flake.nix':
           {
             RemainAfterExit = "yes";
             Restart = "on-error";
             Type = "oneshot";
           }
```
### Steps To Reproduce
Steps to reproduce the behavior:
```nix
  systemd.services.helloWorld = {
    script =
    ''
      echo "Hello World"
    '';
    enable = true;
    description = "example";
    wantedBy = [ "multi-user.target" ];
    serviceConfig = {
      Type = "oneshot";
      Restart = "on-error";
      RemainAfterExit = "yes";
    };
  };
```
### Expected behavior

Should be able to make a oneshot that remains after exit.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@nbraud

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.2, NixOS, 23.11 (Tapir), 23.11.20231128.7c4c205`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `""`
 - nixpkgs: `/etc/nixPath`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/275296
