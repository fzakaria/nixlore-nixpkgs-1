From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/zwave-js: DynamicUser requires world-readable secrets
Date: Mon, 19 May 2025 16:33:00 +0000
Message-ID: <408780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408780
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Secrets should generally be out-of-store and readable only by the necessary users (e.g. 0400 permissions). Many existing secrets solutions (agenix, sops) create `0400 root:root` secrets files by default or can be configured to have 0400 files that are readable by a configurable user.

The zwave-js module currently uses a systemd `DynamicUser` by default. This user does not exist at build-time and therefore cannot be given read permissions for such a secret. Further, its service cannot read 0400 root-owned secrets, so the module's `ExecStartPre` fails at run-time unless extra steps are taken:

To work around this, one can:

- have a world-readable secrets file. Not very "secret."
- manually configure a matching user and group, discarding any benefit of `DynamicUser` (see below)
- prefix the `ExecStartPre` with `+` to run this step with root permissions (see below)
- manually configure `LoadCredentials` (see below)
```nix
users.users.zwavejs = {
  group = "zwavejs";
  isSystemUser = true;
};
users.groups.zwavejs = { };
```
```nix
systemd.services.zwave-js.serviceConfig.ExecStartPre =
  let
    settingsFormat = pkgs.formats.json { };
    configFile = settingsFormat.generate "zwave-js-config.json" config.services.zwave-js.settings;
  in
  lib.mkForce ''+/bin/sh -c "${pkgs.jq}/bin/jq -s '.[0] * .[1]' ${configFile} ${config.services.zwave-js.secretsConfigFile} > /run/zwave-js/config.json"'';
```
```nix
{
    services.zwave-js.secretsConfigFile = "/%d/secrets.json";
    systemd.services.zwave-js.serviceConfig.LoadCredential = "secrets.json:${
        config.sops.secrets."zwavejs.json".path
    }";
}
```
Some discussion here: https://discourse.nixos.org/t/secrets-unreadable-due-to-dyanmicuser/

### Steps to reproduce

Modifying the module's [existing nixosTest](https://github.com/NixOS/nixpkgs/blob/f340e1b51f994c198c0b5a3ef1d0b8ab932e8008/nixos/tests/zwave-js.nix) like so, to have a `0400 root:root` secret, demonstrates the issue:
```nix
{ lib, ... }:

{
  name = "zwave-js";
  meta.maintainers = with lib.maintainers; [ graham33 ];

  nodes = {
    machine = {
      # show that 0400 secrets can be used by the DynamicUser; ideally
      # this would be an out-of-store file, e.g. /run/secrets/jwavejs/secrets.json
      environment.etc."zwavejs/secrets.json" = {
        mode = "0400";
        text = builtins.toJSON {
          securityKeys.S0_Legacy = "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA";
        };
      };
      services.zwave-js = {
        enable = true;
        serialPort = "/dev/null";
        extraFlags = [ "--mock-driver" ];
        secretsConfigFile = "/etc/zwavejs/secrets.json";
      };
    };
  };

  testScript = ''
    start_all()
    machine.wait_for_unit("zwave-js.service")
    machine.wait_for_open_port(3000)
    machine.wait_until_succeeds("journalctl --since -1m --unit zwave-js --grep 'ZwaveJS server listening'")
  '';
}
```
Result:
```
error: builder for '/nix/store/ya4vi4xnhlqg2nq3wnwamc8sjfn7z1gs-vm-test-run-zwave-js.drv' failed with exit code 1;
       last 25 log lines:
       > machine # [    8.708195] systemd[1]: Starting Z-Wave JS Server...
       > machine # [    8.785889] sh[918]: jq: error: Could not open file /etc/zwavejs/secrets.json: Permission denied
       > machine # [    8.787612] sh[918]: jq: error (at /etc/zwavejs/secrets.json:0): object ({"storage":...) and null (null) cannot be multiplied
       > machine # [    8.791657] systemd[1]: zwave-js.service: Control process exited, code=exited, status=2/INVALIDARGUMENT
       > machine # [    8.793592] systemd[1]: zwave-js.service: Failed with result 'exit-code'.
       > machine # [    8.795652] systemd[1]: Failed to start Z-Wave JS Server.
       > machine # [    8.960962] dhcpcd[818]: eth0: soliciting an IPv6 router
       > machine # [    8.962817] dhcpcd[818]: eth0: Router Advertisement from fe80::2
       > machine # [    8.964211] dhcpcd[818]: eth0: adding address fec0::5054:ff:fe12:3456/64
       > machine # [    8.965719] dhcpcd[818]: eth0: adding route to fec0::/64
       > machine # [    8.966901] dhcpcd[818]: eth0: adding default route via fe80::2
       > machine # [    9.142550] systemd[1]: zwave-js.service: Scheduled restart job, restart counter is at 5.
       > machine # [    9.146043] systemd[1]: zwave-js.service: Start request repeated too quickly.
       > machine # [    9.148545] systemd[1]: zwave-js.service: Failed with result 'exit-code'.
       > machine # [    9.150735] systemd[1]: Failed to start Z-Wave JS Server.
       > !!! Traceback (most recent call last):
       > !!!   File "<string>", line 5, in <module>
       > !!!     machine.wait_for_unit("zwave-js.service")
       > !!!
       > !!! RequestedAssertionFailed: unit "zwave-js.service" reached state "failed"
       > cleanup
       > kill machine (pid 11)
       > qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/bin/python3.12)
       > kill vlan (pid 9)
       > (finished: cleanup, in 0.01 seconds)
       For full logs, run:
         nix log /nix/store/ya4vi4xnhlqg2nq3wnwamc8sjfn7z1gs-vm-test-run-zwave-js.drv
```
### Expected behaviour

module should run with secrets readable only for its user

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

I would like to open a PR with one of the above strategies -- the `+` prefix definitely being easiest, the `LoadCredentials` perhaps being the most satisfying -- or an alternative if suggested. I would also include the update to the nixosTest.

My goal would be to have the `zwave-js` module permit an appropriately secure secrets file by default.

Thanks in advance for time and effort in reviewing this!

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.6.51, NixOS, 25.05 (Warbler), 25.05.20250513.a370be6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/y7k0xfdrf6kd6wl0d0mq4w7c59p0mg4l-source`

### Notify maintainers

@graham33

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/408780
