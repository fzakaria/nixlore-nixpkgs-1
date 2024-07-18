From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tio: migrate to by-name and modernize
Date: Thu, 18 Jul 2024 23:53:57 +0000
Message-ID: <328294.patch.45ddfc78e6d5@nixpkgs.nixlore.dev>
In-Reply-To: <328294@nixpkgs.nixlore.dev>
References: <328294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328294/commits/45ddfc78e6d5603ebef9a16372300d8ae9c69e47
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tio/package.nix | 29 +++++++++++++++++++++++++++++
 pkgs/tools/misc/tio/default.nix | 29 -----------------------------
 pkgs/top-level/all-packages.nix |  2 --
 3 files changed, 29 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/by-name/ti/tio/package.nix
 delete mode 100644 pkgs/tools/misc/tio/default.nix

diff --git a/pkgs/by-name/ti/tio/package.nix b/pkgs/by-name/ti/tio/package.nix
new file mode 100644
index 000000000000..d7de1ce210fc
--- /dev/null
+++ b/pkgs/by-name/ti/tio/package.nix
@@ -0,0 +1,29 @@
+{ lib, stdenv, fetchFromGitHub, meson, ninja, pkg-config, glib, inih, lua, bash-completion, darwin }:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tio";
+  version = "3.5";
+
+  src = fetchFromGitHub {
+    owner = "tio";
+    repo = "tio";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-3d3TYHSERIQdw+Iw6qCydGpWRpWrhZwb4SnwV1nVtIk=";
+  };
+
+  strictDeps = true;
+
+  buildInputs = [ inih lua glib ]
+    ++ lib.optionals (stdenv.hostPlatform.isDarwin) [ darwin.apple_sdk.frameworks.IOKit ];
+
+  nativeBuildInputs = [ meson ninja pkg-config bash-completion ];
+
+  meta = with lib; {
+    description = "Serial console TTY";
+    homepage = "https://tio.github.io/";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ yana ];
+    mainProgram = "tio";
+    platforms = platforms.unix;
+  };
+})
diff --git a/pkgs/tools/misc/tio/default.nix b/pkgs/tools/misc/tio/default.nix
deleted file mode 100644
index e4db1320706c..000000000000
--- a/pkgs/tools/misc/tio/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, meson, ninja, pkg-config, glib, inih, lua, bash-completion, darwin }:
-
-stdenv.mkDerivation rec {
-  pname = "tio";
-  version = "3.5";
-
-  src = fetchFromGitHub {
-    owner = "tio";
-    repo = "tio";
-    rev = "v${version}";
-    hash = "sha256-3d3TYHSERIQdw+Iw6qCydGpWRpWrhZwb4SnwV1nVtIk=";
-  };
-
-  strictDeps = true;
-
-  buildInputs = [ inih lua glib ]
-    ++ lib.optionals (stdenv.hostPlatform.isDarwin) [ darwin.apple_sdk.frameworks.IOKit ];
-
-  nativeBuildInputs = [ meson ninja pkg-config bash-completion ];
-
-  meta = with lib; {
-    description = "Serial console TTY";
-    homepage = "https://tio.github.io/";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ yana ];
-    platforms = platforms.unix;
-    mainProgram = "tio";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d6b058a97fd5..f3a8d5f70af1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13411,8 +13411,6 @@ with pkgs;
 
   timer = callPackage ../tools/misc/timer { };
 
-  tio = callPackage ../tools/misc/tio { };
-
   tiv = callPackage ../applications/misc/tiv { };
 
   tkman = callPackage ../tools/misc/tkman { };
