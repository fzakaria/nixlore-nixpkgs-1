From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] coreutils: use selinux support flag
Date: Sat, 05 Apr 2025 01:10:13 +0000
Message-ID: <396168.patch.b8981afbf03c@nixpkgs.nixlore.dev>
In-Reply-To: <396168@nixpkgs.nixlore.dev>
References: <396168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396168/commits/b8981afbf03c35ffcdfe03e26158817fdeb2fd7f
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/coreutils/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
index f87f92363eee..c36a3ce81eb5 100644
--- a/pkgs/tools/misc/coreutils/default.nix
+++ b/pkgs/tools/misc/coreutils/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  config,
   fetchurl,
   autoreconfHook,
   buildPackages,
@@ -16,7 +17,7 @@
   acl,
   attrSupport ? lib.meta.availableOn stdenv.hostPlatform attr,
   attr,
-  selinuxSupport ? false,
+  selinuxSupport ? config.selinuxSupport,
   libselinux,
   libsepol,
   # No openssl in default version, so openssl-induced rebuilds aren't too big.
