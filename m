From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ma: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:53:07 +0000
Message-ID: <601286.patch.5b160b603a2c@nixpkgs.nixlore.dev>
In-Reply-To: <601286@nixpkgs.nixlore.dev>
References: <601286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601286/commits/5b160b603a2ceabb203259e7b583290aca0313db
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/ma/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ma/ma/package.nix b/pkgs/by-name/ma/ma/package.nix
index ec177d76958d..ac94c9348944 100644
--- a/pkgs/by-name/ma/ma/package.nix
+++ b/pkgs/by-name/ma/ma/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  bashNonInteractive,
   tclPackages,
   fetchurl,
 }:
@@ -18,7 +19,11 @@ stdenv.mkDerivation {
     substituteInPlace ./build --replace-fail cc ${lib.getExe stdenv.cc}
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [
+    bashNonInteractive # Shebangs of awd and win
     tclPackages.tk
   ];
 
