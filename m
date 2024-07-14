From: "zierf" <zierf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: teamspeak5_client
Date: Sun, 14 Jul 2024 13:16:09 +0000
Message-ID: <327103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327103
X-GitHub-Login: zierf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build teamspeak5_client for nixos-unstable, as of July 14, 2024

### Build log
```console
[user@system:~]$ sudo nixos-rebuild switch --flake ~/flakes/system#HOSTNAME --show-trace

error: builder for '/nix/store/ndkzvp7pc73qrwzwcbl5y62pzymy9qdx-teamspeak5-client-5.0.0-beta77.drv' failed with exit code 1;
       last 10 log lines:
       >     libgcc_s.so.1 -> found: /nix/store/7gzzk927as120sja4mwqcn28jv08q6s6-gcc-13.3.0-libgcc/lib
       > setting RPATH to: /nix/store/7gzzk927as120sja4mwqcn28jv08q6s6-gcc-13.3.0-libgcc/lib
       > searching for dependencies of /nix/store/9cm6rcqd05nbhnmy0fkp1f2anb7n59hb-teamspeak5-client-5.0.0-beta77/share/teamspeak5-client/soundbackends/libalsa_linux_amd64.so
       >     libasound.so.2 -> found: /nix/store/izp7kdb53fwaldw0xxh14j4nzm7q4lg6-alsa-lib-1.2.11/lib
       >     libgcc_s.so.1 -> found: /nix/store/7gzzk927as120sja4mwqcn28jv08q6s6-gcc-13.3.0-libgcc/lib
       > setting RPATH to: /nix/store/izp7kdb53fwaldw0xxh14j4nzm7q4lg6-alsa-lib-1.2.11/lib:/nix/store/7gzzk927as120sja4mwqcn28jv08q6s6-gcc-13.3.0-libgcc/lib
       > auto-patchelf: 1 dependencies could not be satisfied
       > error: auto-patchelf could not satisfy dependency libgbm.so.1 wanted by /nix/store/9cm6rcqd05nbhnmy0fkp1f2anb7n59hb-teamspeak5-client-5.0.0-beta77/share/teamspeak5-client/libcef.so
       > auto-patchelf failed to find all the required dependencies.
       > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
       For full logs, run 'nix log /nix/store/ndkzvp7pc73qrwzwcbl5y62pzymy9qdx-teamspeak5-client-5.0.0-beta77.drv'.
error: 1 dependencies of derivation '/nix/store/41gla8jfv5yza2kcy1bxi2xhl2q2n06l-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6k1l7qfr8kklc3k73y5zb0lwrmpn189i-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hdy1lzlnmr2r7bkvxvzgr224bh68hwk1-nixos-system-znix-24.11.20240712.7e7c39e.drv' failed to build
```
### Additional context

There were no build problems on my last update on 06.07.2024.

### Notify maintainers

@jojosch @K900

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.7-xanmod1, NixOS, 24.11 (Vicuna), 24.11.20240712.7e7c39e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/qmh8bas1qni03drm0lnjas2azh7h87cn-source`
```
I am using Flakes and here is a diff of my `flake.lock` after executing `nix flake lock --update-input nixpkgs` to update my system:
```DIFF
diff --git a/flake.lock b/flake.lock
index 6a42ae2..0b096c0 100644
--- a/flake.lock
+++ b/flake.lock
@@ -295,11 +295,11 @@
     },
     "nixpkgs_2": {
       "locked": {
-        "lastModified": 1720031269,
-        "narHash": "sha256-rwz8NJZV+387rnWpTYcXaRNvzUSnnF9aHONoJIYmiUQ=",
+        "lastModified": 1720768451,
+        "narHash": "sha256-EYekUHJE2gxeo2pM/zM9Wlqw1Uw2XTJXOSAO79ksc4Y=",
         "owner": "NixOS",
         "repo": "nixpkgs",
-        "rev": "9f4128e00b0ae8ec65918efeba59db998750ead6",
+        "rev": "7e7c39ea35c5cdd002cd4588b03a3fb9ece6fad9",
         "type": "github"
       },
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/327103
