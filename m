From: "PABLEXWorld" <PABLEXWorld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firewalld broken due to nftables
Date: Wed, 06 Mar 2024 14:01:25 +0000
Message-ID: <293778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293778
X-GitHub-Login: PABLEXWorld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I am unable to run firewalld because nftables' python package appears to be broken:
```console
[root@nixos:/home/pablexworld]# nixos-rebuild switch
// trimmed for brevity
warning: the following units failed: firewalld.service

× firewalld.service - firewalld - dynamic firewall daemon
     Loaded: loaded (/etc/systemd/system/firewalld.service; enabled; preset: enabled)
    Drop-In: /nix/store/a0gq0dvmck0pkg6c8xkixw286iw38iaj-system-units/firewalld.service.d
             └─overrides.conf
     Active: failed (Result: exit-code) since Wed 2024-03-06 10:47:09 -03; 163ms ago
       Docs: man:firewalld(1)
    Process: 280063 ExecStart=/nix/store/ww72ipydzkrp8mjbmmdsxk473984xbpq-firewalld-2.0.1/sbin/firewalld --nofork --nopid $FIREWALLD_ARGS (code=exited, status=1/FAILURE)
   Main PID: 280063 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
        CPU: 274ms

mar 06 10:47:08 nixos (irewalld)[280063]: firewalld.service: Referenced but unset environment variable evaluates to an empty string: FIREWALLD_ARGS
mar 06 10:47:08 nixos systemd[1]: Starting firewalld - dynamic firewall daemon...
mar 06 10:47:09 nixos systemd[1]: firewalld.service: Main process exited, code=exited, status=1/FAILURE
mar 06 10:47:09 nixos systemd[1]: firewalld.service: Failed with result 'exit-code'.
mar 06 10:47:09 nixos systemd[1]: Failed to start firewalld - dynamic firewall daemon.
warning: error(s) occurred while switching to the new configuration
```
Running firewalld manually reveals the error:
```console
[root@nixos:/home/pablexworld]# /nix/store/ww72ipydzkrp8mjbmmdsxk473984xbpq-firewalld-2.0.1/sbin/firewalld --nofork --nopid --debug
Traceback (most recent call last):
  File "/nix/store/ww72ipydzkrp8mjbmmdsxk473984xbpq-firewalld-2.0.1/bin/.firewalld-wrapped", line 257, in <module>
    main()
  File "/nix/store/ww72ipydzkrp8mjbmmdsxk473984xbpq-firewalld-2.0.1/bin/.firewalld-wrapped", line 252, in main
    startup(args)
  File "/nix/store/ww72ipydzkrp8mjbmmdsxk473984xbpq-firewalld-2.0.1/bin/.firewalld-wrapped", line 204, in startup
    from firewall.server import server
  File "/nix/store/ww72ipydzkrp8mjbmmdsxk473984xbpq-firewalld-2.0.1/lib/python3.11/site-packages/firewall/server/server.py", line 40, in <module>
    from firewall.server.firewalld import FirewallD
  File "/nix/store/ww72ipydzkrp8mjbmmdsxk473984xbpq-firewalld-2.0.1/lib/python3.11/site-packages/firewall/server/firewalld.py", line 30, in <module>
    from firewall.core.fw import Firewall
  File "/nix/store/ww72ipydzkrp8mjbmmdsxk473984xbpq-firewalld-2.0.1/lib/python3.11/site-packages/firewall/core/fw.py", line 34, in <module>
    from firewall.core import nftables
  File "/nix/store/ww72ipydzkrp8mjbmmdsxk473984xbpq-firewalld-2.0.1/lib/python3.11/site-packages/firewall/core/nftables.py", line 35, in <module>
    from nftables.nftables import Nftables
ModuleNotFoundError: No module named 'nftables'
```
After creating the relevant nix config for my Python environment, I can attest that Python is indeed unable to find the module:
```console
[nix-shell:~]$ python
Python 3.11.6 (main, Oct  2 2023, 13:45:54) [GCC 12.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import nftables
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
ModuleNotFoundError: No module named 'nftables'
>>> 
```
Other modules (I tested with termcolor) are working properly.

### Steps To Reproduce
Steps to reproduce the behavior:
1. add to configuration.nix:
```nix
environment.systemPackages = with pkgs; [
  firewalld
];
systemd.packages = with pkgs; [ firewalld ];
services.dbus.packages = with pkgs; [ firewalld ];
systemd.services.firewalld = {
  aliases = [ "dbus-org.fedoraproject.FirewallD1.service" ];
  wantedBy = [ "multi-user.target" ];
};
```
2. sudo nixos-rebuild switch
3. warning: the following units failed: firewalld.service
4. python.nix:
```nix
let
  pkgs = import <nixpkgs> {};
in pkgs.mkShell {
  packages = [
    (pkgs.python3.withPackages (python-pkgs: [
      python-pkgs.nftables
    ]))
  ];
}
```
5. running nix-shell python.nix and typing import nftables into python yields the error above

### Notify maintainers

@Izorkin

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[pablexworld@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.1-zen1, NixOS, 23.11 (Tapir), 23.11.4835.c8e74c2f83fe`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager-23.11.tar.gz, nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/293778
