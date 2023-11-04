From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kernel update to 6.6.0 breaks CIFS/SMB mounting for DNS-based share addresses
Date: Sat, 04 Nov 2023 20:59:21 +0000
Message-ID: <265521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265521
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`mount.cifs` starts failing with `ENOKEY` if I use a DNS domain for the server address.

### Steps To Reproduce

Command I used is: `mount -t cifs -o vers=3.1.1,cred=/home/u/.secret.txt,uid=1000,gid=100 //smb.server.example.com/scans /home/u/mnt` (mount.cifs version: 7.0 in all cases)

strace from `6.5.9 #1-NixOS SMP PREEMPT_DYNAMIC Wed Oct 25 10:16:30 UTC 2023 x86_64 GNU/Linux`:
```
[pid  3232] mount("//smb.server.example.com/scans", ".", "cifs", 0, "ip=192.168.5.43,unc=\\\\smb.server.example.com\\scans,vers=3.1.1,uid=1000,gid=100,user=u,pass=mypassword") = 0
```
strace from `6.6.0 #1-NixOS SMP PREEMPT_DYNAMIC Mon Oct 30 02:31:08 UTC 2023 x86_64 GNU/Linux`:
```
[pid  4525] mount("//smb.server.example.com/scans", ".", "cifs", 0, "ip=192.168.5.43,unc=\\\\smb.server.example.com\\scans,vers=3.1.1,uid=1000,gid=100,user=u,pass=mypassword") = -1 ENOKEY (Required key not available)
```
Note that when using the IP it still works on 6.6.0:
```
[pid  4537] mount("//192.168.5.43/scans", ".", "cifs", 0, "ip=192.168.5.43,unc=\\\\192.168.5.43\\scans,vers=3.1.1,uid=1000,gid=100,user=u,pass=mypassword") = 0
```
### Expected behavior
The share should be mounted successfully.

### Additional context
* I didn't see anything obvious in the kernel's git log (just skimming the messages) in `fs/smb/client/` in the last 3 months.
* No changes to `configuration.nix` between the offending updates.
* Note that the DNS lookup itself succeeds (i.e. the `ip=` option is populated correctly)
  * Nothing suspicious in `resolvectl monitor` or `tcpdump`.
* No changes on the server side (no other system is affected either).

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
- host os: `Linux 6.6.0, NixOS, 23.11 (Tapir), 23.11.20231102.fa804ed`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.17.1`
- channels(root): `""`
- channels(u): `""`
- nixpkgs: `/nix/store/a56i1y5js340dn1w9r767a8jp34k31n4-source`
```
The update in question (via `nix profile diff-closures --profile /nix/var/nix/profiles/system`):
```
Version 438 -> 439:
android-tools: 34.0.1 → 34.0.4, +1713.0 KiB
android-udev-rules: 20230614 → 20231030
docker-compose: 2.21.0 → 2.23.0, +78.2 KiB
enchant: 2.6.1 → 2.6.2
initrd-linux: 6.5.9 → 6.6, +95.8 KiB
jasper: 2.0.32 → 4.0.0, -129.7 KiB
kernel: +67.1 KiB
ldns: ∅ → 1.8.3, +593.0 KiB
libcpuid: 0.6.3 → 0.6.4, +24.5 KiB
linux: 6.5.9, 6.5.9-modules → 6.6, 6.6-modules, +1531.1 KiB
linux-firmware: 20230919 → 20231030, +7527.5 KiB
mdadm.conf: ε → ∅
nixos-system-myhostname: 23.11.20231029.0cbe9f6 → 23.11.20231102.fa804ed
perf-linux: 6.5.9 → 6.6, -644.2 KiB
source: +290.7 KiB
strace: 6.5 → 6.6
unifont: 15.1.02 → 15.1.03
v4l2loopback-unstable: 2023-02-19-6.5.9 → 2023-02-19-6.6
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/265521
