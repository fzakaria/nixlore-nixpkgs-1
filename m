From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] totem: Enable tests
Date: Thu, 31 Oct 2024 15:16:29 +0000
Message-ID: <352637.patch.575b69102043@nixpkgs.nixlore.dev>
In-Reply-To: <352637@nixpkgs.nixlore.dev>
References: <352637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352637/commits/575b6910204344def09c4cb6f735e99c8d36dedb
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The comment no longer applies.
---
 pkgs/by-name/to/totem/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/to/totem/package.nix b/pkgs/by-name/to/totem/package.nix
index e2f3434a6c15..6f09fde18c4d 100644
--- a/pkgs/by-name/to/totem/package.nix
+++ b/pkgs/by-name/to/totem/package.nix
@@ -83,9 +83,7 @@ stdenv.mkDerivation rec {
     "-Dc_args=-I${glib.dev}/include/gio-unix-2.0"
   ];
 
-  # Tests do not work with GStreamer 1.18.
-  # https://gitlab.gnome.org/GNOME/totem/-/issues/450
-  doCheck = false;
+  doCheck = true;
 
   postPatch = ''
     chmod +x meson_compile_python.py # patchShebangs requires executable file
@@ -97,7 +95,7 @@ stdenv.mkDerivation rec {
     runHook preCheck
 
     xvfb-run -s '-screen 0 800x600x24' \
-      ninja test
+      meson test --print-errorlogs
 
     runHook postCheck
   '';
