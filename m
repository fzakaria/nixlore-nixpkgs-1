From: "David" <158768360+anewdi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ffmpegthumbnailer: Make thumbnailer file point to absolute path
Date: Sun, 08 Sep 2024 23:26:39 +0000
Message-ID: <340624.patch.8dcc6f23e342@nixpkgs.nixlore.dev>
In-Reply-To: <340624@nixpkgs.nixlore.dev>
References: <340624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340624/commits/8dcc6f23e34253ad37c750d591fafcd0ecd78d6d
X-GitHub-Login: anewdi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows use with nautilus(bubblewrap) even if installed in home.packages
---
 pkgs/development/libraries/ffmpegthumbnailer/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/ffmpegthumbnailer/default.nix b/pkgs/development/libraries/ffmpegthumbnailer/default.nix
index 10e9b70d42ed..ff1a8615ab79 100644
--- a/pkgs/development/libraries/ffmpegthumbnailer/default.nix
+++ b/pkgs/development/libraries/ffmpegthumbnailer/default.nix
@@ -39,6 +39,11 @@ stdenv.mkDerivation rec {
       --replace '$'{exec_prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@
   '';
 
+  postInstall = ''
+    substituteInPlace $out/share/thumbnailers/ffmpegthumbnailer.thumbnailer \
+      --replace-fail '=ffmpegthumbnailer' "=$out/bin/ffmpegthumbnailer"
+  '';
+
   meta = with lib; {
     description = "Lightweight video thumbnailer";
     longDescription = "FFmpegthumbnailer is a lightweight video
