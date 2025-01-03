From: "bandithedoge" <bandithedoge@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cnijfilter2: use autoPatchelfHook
Date: Fri, 03 Jan 2025 20:03:45 +0000
Message-ID: <370706.patch.70f50191a027@nixpkgs.nixlore.dev>
In-Reply-To: <370706@nixpkgs.nixlore.dev>
References: <370706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370706/commits/70f50191a02713518f970c00b5ccba2417fb139c
X-GitHub-Login: bandithedoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The resulting binaries are automatically patched to find required dynamic libraries.
`cnijlgmon3` no longer fails because of libstdc++.so.6.
---
 pkgs/by-name/cn/cnijfilter2/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/cn/cnijfilter2/package.nix b/pkgs/by-name/cn/cnijfilter2/package.nix
index 6d2d28bf653b..24eb32f3c68b 100644
--- a/pkgs/by-name/cn/cnijfilter2/package.nix
+++ b/pkgs/by-name/cn/cnijfilter2/package.nix
@@ -4,6 +4,7 @@
   fetchzip,
   autoconf,
   automake,
+  autoPatchelfHook,
   cups,
   glib,
   libxml2,
@@ -25,6 +26,7 @@ stdenv.mkDerivation {
   nativeBuildInputs = [
     automake
     autoconf
+    autoPatchelfHook
   ];
   buildInputs = [
     cups
