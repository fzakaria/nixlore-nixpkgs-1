From: "networkhermit" <networkhermit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/avahi-daemon: make mdns optional and off by default in nssDatabases.hosts to avoid slow dns resolution
Date: Sat, 24 Feb 2024 11:01:09 +0000
Message-ID: <291108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291108
X-GitHub-Login: networkhermit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After enabling `nssmdns` in `avahi`, the dns resolution in my nixos vm is very slow (above 5s), I believe it is caused by the last entry `mdns` in the nss hosts.

### Steps To Reproduce
Steps to reproduce the behavior:

1. Enable `nssmdns` in `services.avahi` in nixos configuration.nix:
```nix
  services.avahi = {
    enable = true;
    nssmdns = true;
    publish = {
      enable = true;
      addresses = true;
    };
  };
```
2. Run `sudo nixos-rebuild switch` and check the generated `/etc/nsswitch.conf`:
```text
hosts:     mymachines mdns_minimal [NOTFOUND=return] files myhostname dns mdns
```
3. Ping some domain for test:
```console
❯ time ping -c 1 -q github.com
PING github.com (20.205.243.166) 56(84) bytes of data.

--- github.com ping statistics ---
1 packets transmitted, 1 received, 0% packet loss, time 0ms
rtt min/avg/max/mdev = 90.951/90.951/90.951/0.000 ms

________________________________________________________
Executed in    5.47 secs      fish           external
   usr time    0.16 millis  159.00 micros    0.00 millis
   sys time    2.11 millis  186.00 micros    1.93 millis
```
4. Add some workaround in nixos configuration.nix:
```nix
system.nssDatabases.hosts = lib.mkAfter ["[!UNAVAIL=return]"];
```
5. Run `sudo nixos-rebuild switch` and check the generated `/etc/nsswitch.conf`:
```text
hosts:     mymachines mdns_minimal [NOTFOUND=return] files myhostname dns [!UNAVAIL=return] mdns
```
6. Ping the same domain again for test:
```console
❯ time ping -c 1 -q github.com
PING github.com (20.205.243.166) 56(84) bytes of data.

--- github.com ping statistics ---
1 packets transmitted, 1 received, 0% packet loss, time 0ms
rtt min/avg/max/mdev = 90.492/90.492/90.492/0.000 ms

________________________________________________________
Executed in  124.60 millis    fish           external
   usr time    1.01 millis  312.00 micros  701.00 micros
   sys time    0.70 millis    0.00 micros  701.00 micros
```
### Expected behavior
No more slow dns resolution above 5s. Add an option to disable the last `mdns` entry and even make it the default.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
In nixos-23.11 and nixos-unstable the `mdns` entry is unconditionally appended to the nss hosts:

https://github.com/NixOS/nixpkgs/blob/3cb4ae6689d2aa3f363516234572613b31212b78/nixos/modules/services/networking/avahi-daemon.nix#L269

https://github.com/NixOS/nixpkgs/blob/cbc4211f0afffe6dfd2478a62615dd5175a13f9a/nixos/modules/services/networking/avahi-daemon.nix#L286

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.78, NixOS, 23.11 (Tapir), 23.11.4621.3cb4ae6689d2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/291108
