From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/35] gifsicle: move to by-name
Date: Thu, 25 Jul 2024 20:39:58 +0000
Message-ID: <329997.patch.66194de34946@nixpkgs.nixlore.dev>
In-Reply-To: <329997@nixpkgs.nixlore.dev>
References: <329997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329997/commits/66194de349468815f3e4f5fcdcdd1f20e9dd4335
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gifsicle/package.nix     | 33 ++++++++++++++++++++++++
 pkgs/tools/graphics/gifsicle/default.nix | 33 ------------------------
 pkgs/top-level/all-packages.nix          |  2 --
 3 files changed, 33 insertions(+), 35 deletions(-)
 create mode 100644 pkgs/by-name/gi/gifsicle/package.nix
 delete mode 100644 pkgs/tools/graphics/gifsicle/default.nix

diff --git a/pkgs/by-name/gi/gifsicle/package.nix b/pkgs/by-name/gi/gifsicle/package.nix
new file mode 100644
index 000000000000..d4d90b118598
--- /dev/null
+++ b/pkgs/by-name/gi/gifsicle/package.nix
@@ -0,0 +1,33 @@
+{ lib, stdenv, fetchurl, xorgproto, libXt, libX11
+, gifview ? false
+, static ? stdenv.hostPlatform.isStatic
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gifsicle";
+  version = "1.95";
+
+  src = fetchurl {
+    url = "https://www.lcdf.org/gifsicle/${pname}-${version}.tar.gz";
+    sha256 = "sha256-snEWRwCf0qExMPO+FgUy7UZTjnYr/A8CDepQYYp9yVA=";
+  };
+
+  buildInputs = lib.optionals gifview [ xorgproto libXt libX11 ];
+
+  configureFlags = lib.optional (!gifview) "--disable-gifview";
+
+  LDFLAGS = lib.optionalString static "-static";
+
+  doCheck = true;
+  checkPhase = ''
+    ./src/gifsicle --info logo.gif
+  '';
+
+  meta = {
+    description = "Command-line tool for creating, editing, and getting information about GIF images and animations";
+    homepage = "https://www.lcdf.org/gifsicle/";
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ zimbatm ];
+  };
+}
diff --git a/pkgs/tools/graphics/gifsicle/default.nix b/pkgs/tools/graphics/gifsicle/default.nix
deleted file mode 100644
index d4d90b118598..000000000000
--- a/pkgs/tools/graphics/gifsicle/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ lib, stdenv, fetchurl, xorgproto, libXt, libX11
-, gifview ? false
-, static ? stdenv.hostPlatform.isStatic
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gifsicle";
-  version = "1.95";
-
-  src = fetchurl {
-    url = "https://www.lcdf.org/gifsicle/${pname}-${version}.tar.gz";
-    sha256 = "sha256-snEWRwCf0qExMPO+FgUy7UZTjnYr/A8CDepQYYp9yVA=";
-  };
-
-  buildInputs = lib.optionals gifview [ xorgproto libXt libX11 ];
-
-  configureFlags = lib.optional (!gifview) "--disable-gifview";
-
-  LDFLAGS = lib.optionalString static "-static";
-
-  doCheck = true;
-  checkPhase = ''
-    ./src/gifsicle --info logo.gif
-  '';
-
-  meta = {
-    description = "Command-line tool for creating, editing, and getting information about GIF images and animations";
-    homepage = "https://www.lcdf.org/gifsicle/";
-    license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ zimbatm ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 12e67bb2de6a..5b806424ec9c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8179,8 +8179,6 @@ with pkgs;
 
   gibo = callPackage ../tools/misc/gibo { };
 
-  gifsicle = callPackage ../tools/graphics/gifsicle { };
-
   gifski = callPackage ../tools/graphics/gifski {
     ffmpeg = ffmpeg_6;
   };
