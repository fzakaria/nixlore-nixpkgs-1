From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darkplaces: add mixxing xorg.libX11 depend
Date: Tue, 01 Apr 2025 23:27:40 +0000
Message-ID: <395329.patch.4c5c6e6a52bd@nixpkgs.nixlore.dev>
In-Reply-To: <395329@nixpkgs.nixlore.dev>
References: <395329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395329/commits/4c5c6e6a52bd216d7d407b9591634cea2036726a
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the build fails on `staging` as:

    ld: cannot find -lX11: No such file or directory
---
 pkgs/by-name/da/darkplaces/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/da/darkplaces/package.nix b/pkgs/by-name/da/darkplaces/package.nix
index cd9bf852657e..17c10f4a57a0 100644
--- a/pkgs/by-name/da/darkplaces/package.nix
+++ b/pkgs/by-name/da/darkplaces/package.nix
@@ -6,6 +6,7 @@
   libjpeg,
   SDL2,
   libvorbis,
+  xorg,
 }:
 stdenv.mkDerivation {
   pname = "darkplaces";
@@ -22,6 +23,7 @@ stdenv.mkDerivation {
     zlib
     libjpeg
     SDL2
+    xorg.libX11
   ];
 
   buildFlags = [ "release" ];
