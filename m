From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] unixbench: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:11:50 +0000
Message-ID: <600996.patch.2f5acd079a6e@nixpkgs.nixlore.dev>
In-Reply-To: <600996@nixpkgs.nixlore.dev>
References: <600996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600996/commits/2f5acd079a6e10db5e61d357eba9d92f36b4460d
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unixbench/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/un/unixbench/package.nix b/pkgs/by-name/un/unixbench/package.nix
index 04d20b10bb44..10314efff45d 100644
--- a/pkgs/by-name/un/unixbench/package.nix
+++ b/pkgs/by-name/un/unixbench/package.nix
@@ -5,6 +5,7 @@
   makeWrapper,
   pandoc,
   installShellFiles,
+  bashNonInteractive,
   perl,
   libxext,
   libx11,
@@ -46,6 +47,8 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail @coreutils@ "${coreutils}"
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
   nativeBuildInputs = [
     makeWrapper
     pandoc
@@ -53,6 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebangs of pgms/multi.sh and pgms/tst.sh
     perl
   ]
   ++ lib.optionals withGL [
