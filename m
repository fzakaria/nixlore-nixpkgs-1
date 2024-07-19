From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Taskserver `service.taskserver.config.debug.tls` configuration has no effect.
Date: Fri, 19 Jul 2024 11:37:17 +0000
Message-ID: <328411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328411
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Configuring `service.taskserver.config.debug.tls` has no effect, because these values are overwritten by `service.taskserver.config.debug`'s scalar value.

### Steps To Reproduce

1. Run the following script, which should copy-paste neatly into a Bash shell or a Bash script file, and will create a temporary directory containing `demo.nix` and three symlinks to derivations that demonstrate the bug:

    ```
    tmpdir="$(mktemp -d --tmpdir taskserver-nixos-demo.XXX)" &&
    cd "$tmpdir" &&

    cat <<'EOF' >demo.nix &&
    {extraConfig ? {}}: let
      # Trivial Taskserver configuration.
      taskserverModule = {services.taskserver.enable = true;};

      # Set up a tiny VM that can demo the bug.
      vmModule = {
        lib,
        modulesPath,
        ...
      }: {
        imports = ["${toString modulesPath}/virtualisation/qemu-vm.nix"];
        system.stateVersion = lib.trivial.release;

        # Log in automatically as root, demo the problem, then shut down the VM as soon as root is
        # finished.
        services.getty.autologinUser = "root";
        systemd.tmpfiles.rules = [
          "f /root/.bash_logout - - - - systemctl poweroff"
          "f /root/.bash_profile - - - - systemctl cat taskserver.service | grep ExecStart="
        ];

        # Set the VM up to log in using the user's current terminal.
        virtualisation.graphics = false;
        virtualisation.qemu.options = ["-serial mon:stdio"];
      };
    in
      import <nixpkgs/nixos/lib/eval-config.nix> {
        modules = [taskserverModule vmModule extraConfig];
      }
    EOF

    nix-instantiate demo.nix -A config.system.build.vm --add-root base-config.drv &&
    nix-instantiate demo.nix -A config.system.build.vm --add-root debug-tls.drv --arg extraConfig '{services.taskserver.config.debug.tls=3;}' &&
    nix-instantiate demo.nix -A config.system.build.vm --add-root ipv4.drv --arg extraConfig '{services.taskserver.config.family="IPv4";}' &&

    ls -l *.drv
    ```
2. Note that in the `ls` output, the derivations for `base-config.drv` and `debug-tls.drv` are identical, so the `services.taskserver.config.debug.tls` configuration has had no effect. The `ipv4.drv` derivation has changed, so this isn't just a bad testcase.

3. For a more practical if more resource-hungry demonstration, after running the above, also run one of the following commands to start the virtual machine defined by the derivation:

   -   `"$(nix-store --realise base-config.drv --add-root base-config)"/bin/run-nixos-vm`
   -   `"$(nix-store --realise debug-tls.drv --add-root debug-tls)"/bin/run-nixos-vm`
   -   `"$(nix-store --realise ipv4.drv --add-root ipv4)"/bin/run-nixos-vm`

4. In each of the resultant VMs, the system will have automatically run `systemctl cat taskserver.service | grep ExecStart=` when you logged in. Note the command in the first two VMs is identical and makes no mention of the `debug.tls` configuration, where the command in the third case has correctly included the `'--family=IPv4'` argument to the `taskd` command.

### Expected behavior
Setting `service.taskserver.config.debug.tls = 3` enables TLS debugging output from Taskserver, or at least there is some other documented configuration to enable TLS debugging in Taskserver.

### Additional context
The issue is that Taskserver configuration is a key-value store where both `debug` and `debug.tls` are keys. The Taskserver module always defines a scalar value for `debug`, so `debug.tls` cannot be set.

The module already works around this for the `server` and `server.cert`/`server.crl`/`server.key` keys, by storing the value for `server` as `server.listen` in the Nix configuration.

There are a few obvious fixes to me:

- Make a similar fix to that for `server`, and define (say) `debug.taskserver` in Nix config to map to `debug` in the taskserver commandline.
- Change the configuration schema to sidestep the problem entirely, e.g.:
    - Make `services.taskserver.config` a list of strings: `["server=localhost:53589" "debug=off" "debug.tls=3"]`
    - Make `services.taskserver.config` an attribute set as it is now, but without nested attribute sets: `{server = "localhost:53589"; debug = false; "debug.tls" = 3;}`
- Note the final option does actually work already, although it requires care to ensure the configuration is merged with the default configuration. Document that by adding a paragraph along the lines of the below:
    > If you need to configure `debug.tls`, use configuration like `services.taskserver.config."debug.tls" = 3`. Configuring `services.taskserver.config.debug.tls` will have no effect, because the value will be overwritten by the default `services.taskserver.config.debug` scalar value. For all other configuration, use the subattribute format, e.g. `services.taskserver.config.queue.size`, as otherwise the values you configure may not merge correctly with the default values in the taskserver module.

My preferred fix is changing the schema, and of the two variants I've proposed above, I prefer the second. But that probably has more backward-compatibility concerns than just adding a key under `debug` to correspond to the Taskserver `debug` configuration (although that would still have some issues), and both options are more work than just documenting the workaround.

### Notify maintainers

@matthiasbeyer @makefu

### Metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.6.39, NixOS, 24.05 (Uakari), 24.05.2761.f12ee5f64c6a`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.18.4`
 - channels(root): `"home-manager-24.05.tar.gz, nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/328411
