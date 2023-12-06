From: "eskytthe" <eskytthe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Systemd functions changed or broken running networkd and NixOS 23.11
Date: Wed, 06 Dec 2023 08:17:09 +0000
Message-ID: <272426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272426
X-GitHub-Login: eskytthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
1. Running hostname NixOS test explicitDomain on 23.11 with networkd enable brakes the test.
2. `getent hosts HOSTNAME` return "localhost" in NixOS 23.11 - not the HOSTNAME as in 23.05.
`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Checkout release-23.11 branch in nixpkgs
2. Enable networkd in hostname NixOS test from NixOS
```
diff --git a/nixos/tests/hostname.nix b/nixos/tests/hostname.nix
index 6122e2ffeb83..2df4c595a4f7 100644
--- a/nixos/tests/hostname.nix
+++ b/nixos/tests/hostname.nix
@@ -21,6 +21,7 @@ let
       };
 
       nodes.machine = { lib, ... }: {
+        networking.useNetworkd = true;
         networking.hostName = hostName;
         networking.domain = domain;
```
2. Run `nix-build -A nixosTests.hostname.explicitDomain`
3. Test brakes here:
```
...
ahost: must succeed: hostname --fqdn
(finished: must succeed: hostname --fqdn, in 0.01 seconds)
ahost: must succeed: dnsdomainname
(finished: must succeed: dnsdomainname, in 0.01 seconds)
cleanup
kill machine (pid 9)
ahost # qemu-kvm: terminating on signal 15 from pid 6 (/nix/store/qp5zys77biz7imbk6yy85q5pdv7qk84j-python3-3.11.6/bin/python3.11)
(finished: cleanup, in 0.03 seconds)
...
```
### Expected behavior
No break of test

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
`getent hosts HOSTNAME` return "localhost" in NixOS 23.11 - not the HOSTNAME as in 23.11. (Host running with networkd enable - not tested without networkd).

E.g:
```
$ getent hosts artihost # NixOS 23.05
::1             artihost

$ getent hosts artihost # NixOS 23.11
::1             localhost
```
Stopping nsncd return "::1  artihost" on the 23.11 host

Is this expected behavior in 23.11?

Did git bisect this change in nsncd to this commit from 25 oct. https://github.com/nix-community/nsncd/commit/47755a26ab3a45a47e55785eb112c817ba1e6bed.

Related to https://github.com/NixOS/nixpkgs/issues/261269?

### Notify maintainers
@Majiir @lukegb @flokli @picnoir

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
(from host running the `getent hosts artihost` on. 
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.63, NixOS, 23.11 (Tapir), 23.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/5rmwxr3q7iwc9kv3y9qwx1c5hpaiywf2-livbszkcj0k60qvb7ipcychw49sc4mcm-source`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/272426
