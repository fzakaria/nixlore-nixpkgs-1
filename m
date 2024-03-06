From: "firesquid6" <jdeiss06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] use a proper go builder
Date: Wed, 06 Mar 2024 01:07:39 +0000
Message-ID: <293622.patch.3b827b80e03d@nixpkgs.nixlore.dev>
In-Reply-To: <293622@nixpkgs.nixlore.dev>
References: <293622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293622/commits/3b827b80e03da86545afe0758a828ceb34b81511
X-GitHub-Login: FireSquid6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dotcopy/default.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/do/dotcopy/default.nix b/pkgs/by-name/do/dotcopy/default.nix
index c4286f8b6b94..4491e307902a 100644
--- a/pkgs/by-name/do/dotcopy/default.nix
+++ b/pkgs/by-name/do/dotcopy/default.nix
@@ -1,21 +1,21 @@
 { lib
-, stdenv
+, buildGoModule
 , fetchzip
 }:
 
-stdenv.mkDerivation rec {
+buildGoModule rec {
   pname = "dotcopy";
-  version = "0.2.9";
+  version = "0.2.14";
 
   src = fetchzip {
-    url = "https://github.com/firesquid6/dotcopy/releases/download/v${version}/dotcopy-v${version}-linux-amd64.tar.gz";
-    hash = "sha256-QBEGtE7r5B39cILAg+Ev1cwfu4nXiMk2jn1NZVFHnyk=";
+    url = "https://github.com/FireSquid6/dotcopy/archive/refs/tags/v${version}.zip";
+    hash = "sha256-oVMsIZUJ7xOBwSlJF+RUIYG0dPMTZ3ftDd9cpRytl7w=";
   };
 
-  installPhase = ''
-    mkdir -p $out/bin
-    mv dotcopy $out/bin
-  '';
+  doCheck = false;
+  vendorSha256 = null;
+
+  subPackages = [ "." ];
 
   meta = with lib; {
     description = "A linux dotfile manager";
