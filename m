From: "ewuuwe" <oswald.xaver@outlook.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] Fix double wrapping
Date: Fri, 08 Dec 2023 21:34:22 +0000
Message-ID: <272993.patch.7e67497d5229@nixpkgs.nixlore.dev>
In-Reply-To: <272993@nixpkgs.nixlore.dev>
References: <272993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272993/commits/7e67497d5229008da1cc3b410f146906b8ca4648
X-GitHub-Login: EwuUwe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/gnome-resources/default.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/system/gnome-resources/default.nix b/pkgs/tools/system/gnome-resources/default.nix
index 083836d275f0..6a9b59ff7eba 100644
--- a/pkgs/tools/system/gnome-resources/default.nix
+++ b/pkgs/tools/system/gnome-resources/default.nix
@@ -56,16 +56,13 @@ stdenv.mkDerivation rec {
     systemd
   ];
 
-  wrapperPath = lib.makeBinPath ([
-    dmidecode
-  ]);
-
-  postFixup = ''
-    # Ensure all dependencies are in PATH
-    wrapProgram $out/bin/resources \
-      --prefix PATH : "${wrapperPath}"
+  postPatch = ''
+    substituteInPlace src/utils/memory.rs \
+      --replace '"dmidecode"' '"${dmidecode}/bin/dmidecode"'
   '';
 
+  mesonFlags = [ "-Dprofile=default" ];
+
   meta = with lib; {
     homepage = "https://github.com/nokyan/resources";
     description = "Monitor your system resources and processes";
