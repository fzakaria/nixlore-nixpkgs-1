From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] gpscorrelate: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 00:16:01 +0000
Message-ID: <601095.patch.e5283636e269@nixpkgs.nixlore.dev>
In-Reply-To: <601095@nixpkgs.nixlore.dev>
References: <601095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601095/commits/e5283636e269dc67e7b27a338026bbd559795069
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpscorrelate/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/gp/gpscorrelate/package.nix b/pkgs/by-name/gp/gpscorrelate/package.nix
index c158caf7b332..456ee507da0c 100644
--- a/pkgs/by-name/gp/gpscorrelate/package.nix
+++ b/pkgs/by-name/gp/gpscorrelate/package.nix
@@ -25,6 +25,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-BwBKCX4fvSb8jOgU8RoCidP/BFCcoGAX4jSifKYu96E=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     desktop-file-utils
     docbook_xml_dtd_42
@@ -50,6 +53,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  # Tests call the exiv2 program
+  nativeCheckInputs = [ exiv2 ];
+
   installTargets = [
     "install"
     "install-po"
