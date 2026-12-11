From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] saunafs: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:17:52 +0000
Message-ID: <601000.patch.8ce21068d8c8@nixpkgs.nixlore.dev>
In-Reply-To: <601000@nixpkgs.nixlore.dev>
References: <601000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601000/commits/8ce21068d8c8da9fe61c4621fb1249ab6feb8973
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/saunafs/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/sa/saunafs/package.nix b/pkgs/by-name/sa/saunafs/package.nix
index 4d983d49fdce..c3ab67218db3 100644
--- a/pkgs/by-name/sa/saunafs/package.nix
+++ b/pkgs/by-name/sa/saunafs/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   nixosTests,
   fetchFromGitHub,
+  bashNonInteractive,
   cmake,
   asciidoctor,
   pkg-config,
@@ -42,12 +43,16 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     asciidoctor
     pkg-config
   ];
   buildInputs = [
+    bashNonInteractive # Shebangs of leil-restoremaster and leil-uraft-helper
     db
     curl
     fmt
