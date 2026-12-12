From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lilo: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:19:42 +0000
Message-ID: <601257.patch.18f537725527@nixpkgs.nixlore.dev>
In-Reply-To: <601257@nixpkgs.nixlore.dev>
References: <601257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601257/commits/18f537725527200482f54e26aa7961eb60c9bea8
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lilo/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/li/lilo/package.nix b/pkgs/by-name/li/lilo/package.nix
index 9e7c74519222..bea796051a42 100644
--- a/pkgs/by-name/li/lilo/package.nix
+++ b/pkgs/by-name/li/lilo/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   dev86,
   sharutils,
+  bashNonInteractive,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -13,11 +14,18 @@ stdenv.mkDerivation (finalAttrs: {
     url = "https://www.joonet.de/lilo/ftp/sources/lilo-${finalAttrs.version}.tar.gz";
     hash = "sha256-4VjxneRWDJNevgUHwht5v/F2GLkjDYB2/oxf/5/b1bE=";
   };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     dev86
     sharutils
   ];
 
+  # Shebangs of mkrescue and the kernel and initramfs hooks
+  buildInputs = [ bashNonInteractive ];
+
   # Workaround build failure on -fno-common toolchains:
   #   ld: identify.o:(.bss+0x0): multiple definition of `identify';
   #     common.o:(.bss+0x160): first defined here
