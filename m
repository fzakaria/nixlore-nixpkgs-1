From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] comedilib: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 00:19:03 +0000
Message-ID: <601097.patch.a0bb487a2a1a@nixpkgs.nixlore.dev>
In-Reply-To: <601097@nixpkgs.nixlore.dev>
References: <601097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601097/commits/a0bb487a2a1a4c6a504a81a3cb99567dc09cf6b7
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/comedilib/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/co/comedilib/package.nix b/pkgs/by-name/co/comedilib/package.nix
index 295b421c7e04..2739899d7043 100644
--- a/pkgs/by-name/co/comedilib/package.nix
+++ b/pkgs/by-name/co/comedilib/package.nix
@@ -3,6 +3,7 @@
   lib,
   fetchFromGitHub,
   autoreconfHook,
+  bashNonInteractive,
   flex,
   bison,
   xmlto,
@@ -25,6 +26,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-3Hl6CHRvSzpNXXT6Z8RRbKKM/DS46+eORF9uYXgT2k0=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoreconfHook
     flex
@@ -38,6 +42,10 @@ stdenv.mkDerivation (finalAttrs: {
     udevCheckHook
   ];
 
+  buildInputs = [
+    bashNonInteractive # Shebang of etc/pcmcia/comedi
+  ];
+
   preConfigure = ''
     patchShebangs --build doc/mkref doc/mkdr perl/Comedi.pm
   '';
