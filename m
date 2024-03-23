From: "jshcmpbll" <jshcmpbll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ndi: 5.6.0 -> 5.6.1 + update src and fix lib symlink
Date: Sat, 23 Mar 2024 02:51:39 +0000
Message-ID: <298259.c2016318922@nixpkgs.nixlore.dev>
In-Reply-To: <298259@nixpkgs.nixlore.dev>
References: <298259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298259#issuecomment-2016318922
X-GitHub-Login: jshcmpbll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Current bin symlink problem:
```
nixos/nixpkgs git:(master*)git --no-pager diff
diff --git a/pkgs/development/libraries/ndi/version.json b/pkgs/development/libraries/ndi/version.json
index 686abdb2c2b7..c0184c27df7e 100644
--- a/pkgs/development/libraries/ndi/version.json
+++ b/pkgs/development/libraries/ndi/version.json
@@ -1 +1 @@
-{"hash": "sha256:4ff4b92f2c5f42d234aa7d142e2de7e9b045c72b46ad5149a459d48efd9218de", "version": "5.6.0"}
+{"hash": "sha256:0wh5bqy9xx08wnfah92pgs4f6xn6mwfyhwdzbhf5ghkbw8pc7z0w", "version": "5.6.0"}
nixos/nixpkgs git:(master*)export NIXPKGS_ALLOW_UNFREE=1; nix build .#ndi --impure
warning: Git tree '/home/jsh/git/nixos/nixpkgs' is dirty
nixos/nixpkgs git:(master*)ls -la result/bin
total 14493
dr-xr-xr-x 2 root root        7 Dec 31  1969 .
dr-xr-xr-x 7 root root        7 Dec 31  1969 ..
lrwxrwxrwx 1 root root       42 Dec 31  1969 libndi.so.5 -> ../../lib/x86_64-linux-gnu/libndi.so.5.6.1
-r-xr-xr-x 1 root root 23711576 Dec 31  1969 ndi-benchmark
-r-xr-xr-x 1 root root   675736 Dec 31  1969 ndi-directory-service
-r-xr-xr-x 1 root root 26545752 Dec 31  1969 ndi-free-audio
-r-xr-xr-x 1 root root 25236856 Dec 31  1969 ndi-record
```
