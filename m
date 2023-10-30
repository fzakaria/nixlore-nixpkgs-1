From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] meritous: migrate to by-name
Date: Mon, 30 Oct 2023 20:28:34 +0000
Message-ID: <264436.patch.398758b86b50@nixpkgs.nixlore.dev>
In-Reply-To: <264436@nixpkgs.nixlore.dev>
References: <264436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264436/commits/398758b86b506192aafe93b6d44d9af6c853d6ea
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meritous/package.nix | 40 ++++++++++++++++++++++++++++
 pkgs/games/meritous/default.nix      | 40 ----------------------------
 pkgs/top-level/all-packages.nix      |  2 --
 3 files changed, 40 insertions(+), 42 deletions(-)
 create mode 100644 pkgs/by-name/me/meritous/package.nix
 delete mode 100644 pkgs/games/meritous/default.nix

diff --git a/pkgs/by-name/me/meritous/package.nix b/pkgs/by-name/me/meritous/package.nix
new file mode 100644
index 000000000000..c7631f2370db
--- /dev/null
+++ b/pkgs/by-name/me/meritous/package.nix
@@ -0,0 +1,40 @@
+{ lib, stdenv, fetchFromGitLab, SDL, SDL_image, SDL_mixer, zlib }:
+
+stdenv.mkDerivation {
+  pname = "meritous";
+  version = "1.4";
+
+  src = fetchFromGitLab {
+    owner = "meritous";
+    repo = "meritous";
+    rev = "314af46d84d2746eec4c30a0f63cbc2e651d5303";
+    sha256 = "1hrwm65isg5nwzydyd8gvgl3p36sbj09rsn228sppr8g5p9sm10x";
+  };
+
+  prePatch = ''
+    substituteInPlace Makefile \
+      --replace "CPPFLAGS +=" "CPPFLAGS += -DSAVES_IN_HOME -DDATADIR=\\\"$out/share/meritous\\\"" \
+      --replace sld-config ${lib.getDev SDL}/bin/sdl-config
+    substituteInPlace src/audio.c \
+      --replace "filename[64]" "filename[256]"
+  '';
+
+  buildInputs = [ SDL SDL_image SDL_mixer zlib ];
+
+  installPhase = ''
+    install -m 555 -D meritous $out/bin/meritous
+    mkdir -p $out/share/meritous
+    cp -r dat/* $out/share/meritous/
+  '';
+
+  hardeningDisable = [ "stackprotector" "fortify" ];
+
+  meta = with lib; {
+    description = "Action-adventure dungeon crawl game";
+    homepage = "http://www.asceai.net/meritous/";
+    license = licenses.gpl3;
+    maintainers = [ maintainers.alexvorobiev ];
+    platforms = platforms.linux;
+  };
+}
+
diff --git a/pkgs/games/meritous/default.nix b/pkgs/games/meritous/default.nix
deleted file mode 100644
index c7631f2370db..000000000000
--- a/pkgs/games/meritous/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{ lib, stdenv, fetchFromGitLab, SDL, SDL_image, SDL_mixer, zlib }:
-
-stdenv.mkDerivation {
-  pname = "meritous";
-  version = "1.4";
-
-  src = fetchFromGitLab {
-    owner = "meritous";
-    repo = "meritous";
-    rev = "314af46d84d2746eec4c30a0f63cbc2e651d5303";
-    sha256 = "1hrwm65isg5nwzydyd8gvgl3p36sbj09rsn228sppr8g5p9sm10x";
-  };
-
-  prePatch = ''
-    substituteInPlace Makefile \
-      --replace "CPPFLAGS +=" "CPPFLAGS += -DSAVES_IN_HOME -DDATADIR=\\\"$out/share/meritous\\\"" \
-      --replace sld-config ${lib.getDev SDL}/bin/sdl-config
-    substituteInPlace src/audio.c \
-      --replace "filename[64]" "filename[256]"
-  '';
-
-  buildInputs = [ SDL SDL_image SDL_mixer zlib ];
-
-  installPhase = ''
-    install -m 555 -D meritous $out/bin/meritous
-    mkdir -p $out/share/meritous
-    cp -r dat/* $out/share/meritous/
-  '';
-
-  hardeningDisable = [ "stackprotector" "fortify" ];
-
-  meta = with lib; {
-    description = "Action-adventure dungeon crawl game";
-    homepage = "http://www.asceai.net/meritous/";
-    license = licenses.gpl3;
-    maintainers = [ maintainers.alexvorobiev ];
-    platforms = platforms.linux;
-  };
-}
-
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 48a4b0d74373..cd8536255e00 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37436,8 +37436,6 @@ with pkgs;
 
   mar1d = callPackage ../games/mar1d { } ;
 
-  meritous = callPackage ../games/meritous { };
-
   oh-my-git = callPackage ../games/oh-my-git { };
 
   opendune = callPackage ../games/opendune { };
