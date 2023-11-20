From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/26] snekim: build with lockfile
Date: Mon, 20 Nov 2023 10:30:29 +0000
Message-ID: <268685.patch.5ca0325b65e0@nixpkgs.nixlore.dev>
In-Reply-To: <268685@nixpkgs.nixlore.dev>
References: <268685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268685/commits/5ca0325b65e0cd63574ae2ef6720dc80f6bf0ac9
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snekim/lock.json   | 40 ++++++++++++++++++++++++++++++
 pkgs/by-name/sn/snekim/package.nix | 31 +++++++++++++++++++++++
 pkgs/games/snekim/default.nix      | 34 -------------------------
 pkgs/top-level/all-packages.nix    |  2 --
 pkgs/top-level/nim-overrides.nix   |  6 +++++
 5 files changed, 77 insertions(+), 36 deletions(-)
 create mode 100644 pkgs/by-name/sn/snekim/lock.json
 create mode 100644 pkgs/by-name/sn/snekim/package.nix
 delete mode 100644 pkgs/games/snekim/default.nix

diff --git a/pkgs/by-name/sn/snekim/lock.json b/pkgs/by-name/sn/snekim/lock.json
new file mode 100644
index 000000000000..d381dd989411
--- /dev/null
+++ b/pkgs/by-name/sn/snekim/lock.json
@@ -0,0 +1,40 @@
+{
+  "depends": [
+    {
+      "method": "fetchzip",
+      "packages": [
+        "nimraylib_now"
+      ],
+      "path": "/nix/store/vcq7r99jnqh6cj6cdd5227pymk9rnk7g-source",
+      "ref": "v0.15.0",
+      "rev": "59154abcbc4cf89b4c674f402db026dea216da7b",
+      "sha256": "0b6rn9y1d5fpkdf16g0bjrkj39sq1iyq0zlkwi1xmsbq681j5inp",
+      "srcDir": "src",
+      "url": "https://github.com/greenfork/nimraylib_now/archive/59154abcbc4cf89b4c674f402db026dea216da7b.tar.gz"
+    },
+    {
+      "method": "fetchzip",
+      "packages": [
+        "regex"
+      ],
+      "path": "/nix/store/vfs4ysdw2kvyp18jwpbvb9wfh1ajz0a9-source",
+      "ref": "v0.23.0",
+      "rev": "577c4ec3b235c5fd2653a9c86cbc4a576cfc0869",
+      "sha256": "0401f9m2m2h6bikl3hffyhaw5fc2nbjdf5mj4z9wckmm9lx9hpkl",
+      "srcDir": "src",
+      "url": "https://github.com/nitely/nim-regex/archive/577c4ec3b235c5fd2653a9c86cbc4a576cfc0869.tar.gz"
+    },
+    {
+      "method": "fetchzip",
+      "packages": [
+        "unicodedb"
+      ],
+      "path": "/nix/store/wpilzdf8vdwp7w129yrl821p9qvl3ky3-source",
+      "ref": "0.12.0",
+      "rev": "b055310c08db8f879057b4fec15c8301ee93bb2a",
+      "sha256": "0w77h75vrgp6jiq4dd9i2m4za2cf8qhjkz2wlxiz27yn2isjrndy",
+      "srcDir": "src",
+      "url": "https://github.com/nitely/nim-unicodedb/archive/b055310c08db8f879057b4fec15c8301ee93bb2a.tar.gz"
+    }
+  ]
+}
diff --git a/pkgs/by-name/sn/snekim/package.nix b/pkgs/by-name/sn/snekim/package.nix
new file mode 100644
index 000000000000..e041c1f0e314
--- /dev/null
+++ b/pkgs/by-name/sn/snekim/package.nix
@@ -0,0 +1,31 @@
+{ lib, buildNimPackage, fetchFromGitea, raylib }:
+
+buildNimPackage (finalAttrs: {
+  pname = "snekim";
+  version = "1.2.0";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "annaaurora";
+    repo = "snekim";
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-Qgvq4CkGvNppYFpITCCifOHtVQYRQJPEK3rTJXQkTvI=";
+  };
+
+  strictDeps = true;
+  lockFile = ./lock.json;
+
+  nimFlags = [ "-d:nimraylib_now_shared" ];
+
+  postInstall = ''
+    install -D snekim.desktop -t $out/share/applications
+    install -D icons/hicolor/48x48/snekim.svg -t $out/share/icons/hicolor/48x48/apps
+  '';
+
+  meta = {
+    homepage = "https://codeberg.org/annaaurora/snekim";
+    description = "A simple implementation of the classic snake game";
+    license = lib.licenses.lgpl3Only;
+    maintainers = [ lib.maintainers.annaaurora ];
+  };
+})
diff --git a/pkgs/games/snekim/default.nix b/pkgs/games/snekim/default.nix
deleted file mode 100644
index 524f03252250..000000000000
--- a/pkgs/games/snekim/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ lib, nimPackages, fetchFromGitea, raylib }:
-
-nimPackages.buildNimPackage rec {
-  pname = "snekim";
-  version = "1.2.0";
-
-  nimBinOnly = true;
-
-  src = fetchFromGitea {
-    domain = "codeberg.org";
-    owner = "annaaurora";
-    repo = "snekim";
-    rev = "v${version}";
-    sha256 = "sha256-Qgvq4CkGvNppYFpITCCifOHtVQYRQJPEK3rTJXQkTvI=";
-  };
-
-  strictDeps = true;
-
-  buildInputs = [ nimPackages.nimraylib-now raylib ];
-
-  nimFlags = [ "-d:nimraylib_now_shared" ];
-
-  postInstall = ''
-    install -D snekim.desktop -t $out/share/applications
-    install -D icons/hicolor/48x48/snekim.svg -t $out/share/icons/hicolor/48x48/apps
-  '';
-
-  meta = with lib; {
-    homepage = "https://codeberg.org/annaaurora/snekim";
-    description = "A simple implementation of the classic snake game";
-    license = licenses.lgpl3Only;
-    maintainers = with maintainers; [ annaaurora ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2957d91b73b2..aacad8cea5e8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2814,8 +2814,6 @@ with pkgs;
 
   simplenes = callPackage ../applications/emulators/simplenes { };
 
-  snekim = callPackage ../games/snekim { };
-
   snes9x = callPackage ../applications/emulators/snes9x { };
 
   snes9x-gtk = callPackage ../applications/emulators/snes9x {
diff --git a/pkgs/top-level/nim-overrides.nix b/pkgs/top-level/nim-overrides.nix
index bb1aaf36bac9..910f5c8bcae4 100644
--- a/pkgs/top-level/nim-overrides.nix
+++ b/pkgs/top-level/nim-overrides.nix
@@ -5,6 +5,7 @@
 , libsass
 , openssl
 , pkg-config
+, raylib
 , SDL2
 , tkrzw
 , xorg
@@ -31,6 +32,11 @@
       buildInputs = buildInputs ++ [ getdns ];
     };
 
+  nimraylib_now = lockAttrs: finalAttrs:
+    { buildInputs ? [ ], ... }: {
+      buildInputs = buildInputs ++ [ raylib ];
+    };
+
   sass = lockAttrs: finalAttrs:
     { buildInputs ? [ ], ... }: {
       buildInputs = buildInputs ++ [ libsass ];
