From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] guile-xcb: migrate to by-name
Date: Fri, 04 Oct 2024 12:36:15 +0000
Message-ID: <346423.patch.43c282915c02@nixpkgs.nixlore.dev>
In-Reply-To: <346423@nixpkgs.nixlore.dev>
References: <346423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346423/commits/43c282915c02656f70b6eb397682d917458a1aa6
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-xcb/package.nix         | 46 +++++++++++++++++++
 .../guile-modules/guile-xcb/default.nix       | 46 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 47 insertions(+), 47 deletions(-)
 create mode 100644 pkgs/by-name/gu/guile-xcb/package.nix
 delete mode 100644 pkgs/development/guile-modules/guile-xcb/default.nix

diff --git a/pkgs/by-name/gu/guile-xcb/package.nix b/pkgs/by-name/gu/guile-xcb/package.nix
new file mode 100644
index 000000000000..2102e395d0b3
--- /dev/null
+++ b/pkgs/by-name/gu/guile-xcb/package.nix
@@ -0,0 +1,46 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, autoreconfHook
+, guile
+, pkg-config
+, texinfo
+}:
+
+stdenv.mkDerivation rec {
+  pname = "guile-xcb";
+  version = "unstable-2017-05-29";
+
+  src = fetchFromGitHub {
+    owner = "mwitmer";
+    repo = pname;
+    rev = "db7d5a393cc37a56f66541b3f33938b40c6f35b3";
+    hash = "sha256-zbIsEIPwNJ1YXMZTDw2DfzufC+IZWfcWgZHbuv7bhJs=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+  buildInputs = [
+    guile
+    texinfo
+  ];
+
+  configureFlags = [
+    "--with-guile-site-dir=$(out)/${guile.siteDir}"
+    "--with-guile-site-ccache-dir=$(out)/${guile.siteCcacheDir}"
+  ];
+
+  makeFlags = [
+    "GUILE_AUTO_COMPILE=0"
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/mwitmer/guile-xcb";
+    description = "XCB bindings for Guile";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ vyp ];
+    platforms = guile.meta.platforms;
+  };
+}
diff --git a/pkgs/development/guile-modules/guile-xcb/default.nix b/pkgs/development/guile-modules/guile-xcb/default.nix
deleted file mode 100644
index 2102e395d0b3..000000000000
--- a/pkgs/development/guile-modules/guile-xcb/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, autoreconfHook
-, guile
-, pkg-config
-, texinfo
-}:
-
-stdenv.mkDerivation rec {
-  pname = "guile-xcb";
-  version = "unstable-2017-05-29";
-
-  src = fetchFromGitHub {
-    owner = "mwitmer";
-    repo = pname;
-    rev = "db7d5a393cc37a56f66541b3f33938b40c6f35b3";
-    hash = "sha256-zbIsEIPwNJ1YXMZTDw2DfzufC+IZWfcWgZHbuv7bhJs=";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-  ];
-  buildInputs = [
-    guile
-    texinfo
-  ];
-
-  configureFlags = [
-    "--with-guile-site-dir=$(out)/${guile.siteDir}"
-    "--with-guile-site-ccache-dir=$(out)/${guile.siteCcacheDir}"
-  ];
-
-  makeFlags = [
-    "GUILE_AUTO_COMPILE=0"
-  ];
-
-  meta = with lib; {
-    homepage = "https://github.com/mwitmer/guile-xcb";
-    description = "XCB bindings for Guile";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ vyp ];
-    platforms = guile.meta.platforms;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 76ac3989e23a..1baa48fb72c3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16805,7 +16805,7 @@ with pkgs;
 
   guile-ssh = callPackage ../development/guile-modules/guile-ssh { };
 
-  guile-xcb = callPackage ../development/guile-modules/guile-xcb {
+  guile-xcb = callPackage ../by-name/gu/guile-xcb/package.nix {
     guile = guile_2_2;
   };
 
