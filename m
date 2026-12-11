From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] dawn: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:23:51 +0000
Message-ID: <601010.patch.0584a5e0c48b@nixpkgs.nixlore.dev>
In-Reply-To: <601010@nixpkgs.nixlore.dev>
References: <601010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601010/commits/0584a5e0c48b04138c8d858541cc35d8b125e1b3
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dawn/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/da/dawn/package.nix b/pkgs/by-name/da/dawn/package.nix
index 1fd7019af0fa..d06d5fde92d4 100644
--- a/pkgs/by-name/da/dawn/package.nix
+++ b/pkgs/by-name/da/dawn/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   tk,
   makeWrapper,
+  bashNonInteractive,
 }:
 
 stdenv.mkDerivation rec {
@@ -24,6 +25,12 @@ stdenv.mkDerivation rec {
   '';
 
   nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [
+    bashNonInteractive # Shebangs of DAWN_GUI, dawninetd and dawnunixd
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   dontConfigure = true;
 
