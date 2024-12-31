From: "Petr Portnov" <mrjarviscraft+nix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ultrastar-creator: specify mainProgram
Date: Tue, 31 Dec 2024 13:45:51 +0000
Message-ID: <369670.patch.f16ebb865456@nixpkgs.nixlore.dev>
In-Reply-To: <369670@nixpkgs.nixlore.dev>
References: <369670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369670/commits/f16ebb8654560e7e56015d6feed230c489f7e9d4
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ultrastar-creator/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/ultrastar-creator/default.nix b/pkgs/tools/misc/ultrastar-creator/default.nix
index 013c3d5e07ae..05772fba6bec 100644
--- a/pkgs/tools/misc/ultrastar-creator/default.nix
+++ b/pkgs/tools/misc/ultrastar-creator/default.nix
@@ -27,7 +27,7 @@ mkDerivation {
   };
 
   postPatch = ''
-    # we don’t want prebuild binaries checked into version control!
+    # we don’t want prebuilt binaries checked into version control!
     rm -rf lib include
     sed -e "s|DESTDIR =.*$|DESTDIR = $out/bin|" \
         -e 's|-L".*unix"||' \
@@ -54,6 +54,7 @@ mkDerivation {
   ];
 
   meta = with lib; {
+    mainProgram = "UltraStar-Creator";
     description = "Ultrastar karaoke song creation tool";
     homepage = "https://github.com/UltraStar-Deluxe/UltraStar-Creator";
     license = licenses.gpl2Only;
