From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ventoy: writing to /var/log/ventoy.log
Date: Thu, 11 Jul 2024 22:52:46 +0000
Message-ID: <326397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326397
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

After installing the ventoy package:
```
$ nix shell nixpkgs#ventoy
```
Running ventoy against a usb drive:
```
$ sudo ventoy -i /dev/sda
...
writing data to disk ...
sync data ...
esp partition processing ...

Install Ventoy to /dev/sda successfully finished.
```
Results in a log:
```
$ tail /var/log/ventoy.log
check tool work ok
root permission check ok ...
install Ventoy ...
/dev/sda1 not exist
format_ventoy_disk_mbr 0 /dev/sda parted ...
part1_start_sector=2048  part1_end_sector=59998207
part2_start_sector=59998208  part2_end_sector=60063743
format disk by parted ...
test uuid: 00000000  19 25 b1 a9 66 ad 4c 41  9a 86 ce d4 9c 0f c8 8f  |.%..f.LA........|
00000010
```
I noticed that ventoy is writing a log to `/var/log/ventoy.log`. This seems like odd behavior for the pkg. Normally ventoy writes to the current directory but its been patched in nixpkgs: https://github.com/ventoy/Ventoy/blob/cb209f9b9e02f3fb3a09a6e88d49bcef9f95511f/INSTALL/tool/ventoy_lib.sh#L32

I'm happy to put in a PR but wanted to get some feedback before hand.

### Steps To Reproduce
```
$ nix shell nixpkgs#ventoy
$ sudo ventoy -i <some disk>
$ tail /var/log/ventoy.log
```
### Expected behavior
I would expect the log to be written to current directory where I've executed the script.

### Notify maintainers

@AndersonTorres

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.12, NixOS, 24.05 (Uakari), 24.05.20240630.7dca152`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - channels(root): `"nixos-22.05.3300.82379884b2e"`
 - nixpkgs: `/nix/store/88ii9yk46c0acdrv14lgvpxn0a23afv8-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/326397
