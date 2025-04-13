From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: switch-to-configuration-ng: Could not acquire lock
Date: Sun, 13 Apr 2025 13:51:33 +0000
Message-ID: <398370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398370
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I'm using `nixos-rebuild-ng`, while remote rebuild, running:
```
nixos-rebuild switch --flake .#eihort --target-host root@192.168.1.16 -vvv
```
command failed, tail lines of log:

log
```
...
debug1: Remote: /etc/ssh/authorized_keys.d/root:1: key options: agent-forwarding port-forwarding pty user-rc x11-forwarding
debug1: Remote: /etc/ssh/authorized_keys.d/root:1: key options: agent-forwarding port-forwarding pty user-rc x11-forwarding
debug1: Sending command: nix-store --serve --write
debug1: mux_client_request_session: master session id: 2
copying 0 paths...
starting pool of 23 threads
starting pool of 23 threads
killing process 645342
debug1: channel 1: free: mux-control, nchannels 3
debug: nixos_rebuild.process: calling run with args=['ssh', '-o', 'ControlMaster=auto', '-o', 'ControlPath=/tmp/nixos-rebuild.a38uf35t/ssh-%n', '-o', 'ControlPersist=60', 'root@192.168.1.16', '--', 'nix-env', '-p', '/nix/var/nix/profiles/system', '--set', '/nix/store/n7dbwpj3gkhjqcqy163na9awismqa2dn-nixos-system-eihort-25.05.20250406.da98c5d'], kwargs={}, extra_env=None
debug1: client_input_channel_req: channel 2 rtype exit-status reply 0
debug1: client_input_channel_req: no sink for exit-status on channel 2
debug1: channel 2: free: client-session, nchannels 2
debug1: multiplexing control connection
debug1: channel 1: new mux-control [mux-control] (inactive timeout: 0)
debug1: channel 2: new session [client-session] (inactive timeout: 0)
debug1: Sending command: nix-env -p /nix/var/nix/profiles/system --set /nix/store/n7dbwpj3gkhjqcqy163na9awismqa2dn-nixos-system-eihort-25.05.20250406.da98c5d
debug1: client_input_channel_req: channel 2 rtype exit-status reply 0
debug1: client_input_channel_req: channel 2 rtype eow@openssh.com reply 0
debug1: channel 2: free: client-session, nchannels 3
debug1: channel 1: free: mux-control, nchannels 2
debug: nixos_rebuild.process: calling run with args=['ssh', '-o', 'ControlMaster=auto', '-o', 'ControlPath=/tmp/nixos-rebuild.a38uf35t/ssh-%n', '-o', 'ControlPersist=60', 'root@192.168.1.16', '--', 'env', 'NIXOS_INSTALL_BOOTLOADER=0', '/nix/store/n7dbwpj3gkhjqcqy163na9awismqa2dn-nixos-system-eihort-25.05.20250406.da98c5d/bin/switch-to-configuration', 'switch'], kwargs={}, extra_env={'NIXOS_INSTALL_BOOTLOADER': '0'}
debug1: multiplexing control connection
debug1: channel 1: new mux-control [mux-control] (inactive timeout: 0)
debug1: channel 2: new session [client-session] (inactive timeout: 0)
debug1: Sending command: env NIXOS_INSTALL_BOOTLOADER=0 /nix/store/n7dbwpj3gkhjqcqy163na9awismqa2dn-nixos-system-eihort-25.05.20250406.da98c5d/bin/switch-to-configuration switch
Could not acquire lock
debug1: client_input_channel_req: channel 2 rtype exit-status reply 0
debug1: client_input_channel_req: channel 2 rtype eow@openssh.com reply 0
debug1: channel 2: free: client-session, nchannels 3
debug1: channel 1: free: mux-control, nchannels 2
Traceback (most recent call last):
  File "/nix/store/c104wwk962adjwi2ifksjnw7apb5xggb-nixos-rebuild-ng-0.0.0/lib/python3.12/site-packages/nixos_rebuild/__init__.py", line 562, in main
    execute(sys.argv)
  File "/nix/store/c104wwk962adjwi2ifksjnw7apb5xggb-nixos-rebuild-ng-0.0.0/lib/python3.12/site-packages/nixos_rebuild/__init__.py", line 503, in execute
    nix.switch_to_configuration(
  File "/nix/store/c104wwk962adjwi2ifksjnw7apb5xggb-nixos-rebuild-ng-0.0.0/lib/python3.12/site-packages/nixos_rebuild/nix.py", line 578, in switch_to_configuration
    run_wrapper(
  File "/nix/store/c104wwk962adjwi2ifksjnw7apb5xggb-nixos-rebuild-ng-0.0.0/lib/python3.12/site-packages/nixos_rebuild/process.py", line 132, in run_wrapper
    r = subprocess.run(
        ^^^^^^^^^^^^^^^
  File "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/lib/python3.12/subprocess.py", line 573, in run
    raise CalledProcessError(retcode, process.args,
subprocess.CalledProcessError: Command '['ssh', '-o', 'ControlMaster=auto', '-o', 'ControlPath=/tmp/nixos-rebuild.a38uf35t/ssh-%n', '-o', 'ControlPersist=60', 'root@192.168.1.16', '--', 'env', 'NIXOS_INSTALL_BOOTLOADER=0', '/nix/store/n7dbwpj3gkhjqcqy163na9awismqa2dn-nixos-system-eihort-25.05.20250406.da98c5d/bin/switch-to-configuration', 'switch']' returned non-zero exit status 11.
debug: nixos_rebuild.process: calling run with args=['ssh', '-o', 'ControlPath=/tmp/nixos-rebuild.a38uf35t/ssh-192.168.1.16', '-O', 'exit', 'dummyhost'], kwargs={'capture_output': True}, extra_env=None
debug1: multiplexing control connection
debug1: channel 1: new mux-control [mux-control] (inactive timeout: 0)
debug1: channel 0: free: /tmp/nixos-rebuild.a38uf35t/ssh-192.168.1.16, nchannels 2
debug1: channel 1: free: mux-control, nchannels 1
Transferred: sent 181740, received 181140 bytes, in 0.6 seconds
Bytes per second: sent 310360.5, received 309335.8
debug1: Exit status -1
debug: nixos_rebuild.process: captured output stdout='', stderr='Exit request sent.\n'
```
while manually run the `switch-to-configuration`:
```
> sudo env NIXOS_INSTALL_BOOTLOADER=0 /nix/store/n7dbwpj3gkhjqcqy163na9awismqa2dn-nixos-system-eihort-25.05.20250406.da98c5d/bin/switch-to-configuration
Usage: switch-to-configuration [check|switch|boot|test|dry-activate]
check:        run pre-switch checks and exit
switch:       make the configuration the boot default and activate now
boot:         make the configuration the boot default
test:         activate the configuration, but don't make it the boot default
dry-activate: show what would be done if this configuration were activated

elen in eihort /var/lib 
> sudo env NIXOS_INSTALL_BOOTLOADER=0 /nix/store/n7dbwpj3gkhjqcqy163na9awismqa2dn-nixos-system-eihort-25.05.20250406.da98c5d/bin/switch-to-configuration check
Could not acquire lock
```
[config](https://github.com/oluceps/nixos-config)

### Steps to reproduce

nixos-rebuild switch --flake .#host --target-host root@192.168.1.16 -vvv

### Expected behaviour

switch success

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

build machine:
```
> nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.0, NixOS, 25.05 (Warbler), 25.05.20250324.621f886`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/mlvnc0z62rnkz9chn482c6ad3am6yj8h-source`
```
target machine:
```
elen in eihort /var/lib 2s
> nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.0, NixOS, 25.05 (Warbler), 25.05.20250406.da98c5d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.13`
 - nixpkgs: `/nix/store/dda1fgi0jrqh3aj4rhbmmf6svimk5ybc-source`
```
### Notify maintainers

@thiagokokada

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
GitHub: https://github.com/NixOS/nixpkgs/issues/398370
