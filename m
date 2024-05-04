From: "Tomo" <68489118+Tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] craftos-pc: enable strictDeps
Date: Sat, 04 May 2024 21:12:39 +0000
Message-ID: <309113.patch.6631259d7c64@nixpkgs.nixlore.dev>
In-Reply-To: <309113@nixpkgs.nixlore.dev>
References: <309113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309113/commits/6631259d7c64907c02b721987a39265d02915e39
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/craftos-pc/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/emulators/craftos-pc/default.nix b/pkgs/applications/emulators/craftos-pc/default.nix
index fe2654a31fc7..0d077d7669f2 100644
--- a/pkgs/applications/emulators/craftos-pc/default.nix
+++ b/pkgs/applications/emulators/craftos-pc/default.nix
@@ -43,6 +43,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ patchelf unzip ];
   buildInputs = [ poco openssl SDL2 SDL2_mixer ncurses libpng pngpp libwebp ];
+  strictDeps = true;
 
   preBuild = ''
     cp -R ${craftos2-lua}/* ./craftos2-lua/
