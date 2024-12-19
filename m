From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wsjtx: fix and enable strictDeps
Date: Thu, 19 Dec 2024 19:50:14 +0000
Message-ID: <366619.patch.e19ce2cf9555@nixpkgs.nixlore.dev>
In-Reply-To: <366619@nixpkgs.nixlore.dev>
References: <366619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366619/commits/e19ce2cf9555cc860a9e5b72116a26f83719f235
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/wsjtx/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/radio/wsjtx/default.nix b/pkgs/applications/radio/wsjtx/default.nix
index 09a5fd5f80d6..ef3eb6b003f6 100644
--- a/pkgs/applications/radio/wsjtx/default.nix
+++ b/pkgs/applications/radio/wsjtx/default.nix
@@ -36,6 +36,7 @@ stdenv.mkDerivation rec {
     asciidoctor
     cmake
     gfortran
+    hamlib_4 # rigctl
     libtool
     pkg-config
     qttools
@@ -53,6 +54,8 @@ stdenv.mkDerivation rec {
     boost
   ];
 
+  strictDeps = true;
+
   meta = with lib; {
     description = "Weak-signal digital communication modes for amateur radio";
     longDescription = ''
