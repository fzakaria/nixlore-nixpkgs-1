From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] loksh: migrate to by-name
Date: Thu, 04 Jan 2024 14:21:40 +0000
Message-ID: <278703.patch.ceca46a62cd9@nixpkgs.nixlore.dev>
In-Reply-To: <278703@nixpkgs.nixlore.dev>
References: <278703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278703/commits/ceca46a62cd9b7de74ce2171522c2027fd75376f
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/loksh/package.nix | 60 +++++++++++++++++++++++++++++++
 pkgs/shells/loksh/default.nix     | 60 -------------------------------
 pkgs/top-level/all-packages.nix   |  2 --
 3 files changed, 60 insertions(+), 62 deletions(-)
 create mode 100644 pkgs/by-name/lo/loksh/package.nix
 delete mode 100644 pkgs/shells/loksh/default.nix

diff --git a/pkgs/by-name/lo/loksh/package.nix b/pkgs/by-name/lo/loksh/package.nix
new file mode 100644
index 000000000000..39231e6e1442
--- /dev/null
+++ b/pkgs/by-name/lo/loksh/package.nix
@@ -0,0 +1,60 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, meson
+, ncurses
+, ninja
+, pkg-config
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "loksh";
+  version = "7.4";
+
+  src = fetchFromGitHub {
+    owner = "dimkr";
+    repo = finalAttrs.pname;
+    rev = finalAttrs.version;
+    fetchSubmodules = true;
+    sha256 = "sha256-gQK9gq6MsKVyOikOW0sW/SbIM1K/3I8pn58P/SqzKys=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    ncurses
+  ];
+
+  strictDeps = true;
+
+  postInstall = ''
+    mv $out/bin/ksh $out/bin/loksh
+    mv $out/share/man/man1/ksh.1 $out/share/man/man1/loksh.1
+    mv $out/share/man/man1/sh.1 $out/share/man/man1/loksh-sh.1
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/dimkr/loksh";
+    description = "Linux port of OpenBSD's ksh";
+    longDescription = ''
+      loksh is a Linux port of OpenBSD's ksh.
+
+      Unlike other ports of ksh, loksh targets only one platform, follows
+      upstream closely and keeps changes to a minimum. loksh does not add any
+      extra features; this reduces the risk of introducing security
+      vulnerabilities and makes loksh a good fit for resource-constrained
+      systems.
+    '';
+    license = licenses.publicDomain;
+    maintainers = with maintainers; [ cameronnemo ];
+    platforms = platforms.linux;
+  };
+
+  passthru = {
+    shellPath = "/bin/loksh";
+  };
+})
diff --git a/pkgs/shells/loksh/default.nix b/pkgs/shells/loksh/default.nix
deleted file mode 100644
index 39231e6e1442..000000000000
--- a/pkgs/shells/loksh/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, meson
-, ncurses
-, ninja
-, pkg-config
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "loksh";
-  version = "7.4";
-
-  src = fetchFromGitHub {
-    owner = "dimkr";
-    repo = finalAttrs.pname;
-    rev = finalAttrs.version;
-    fetchSubmodules = true;
-    sha256 = "sha256-gQK9gq6MsKVyOikOW0sW/SbIM1K/3I8pn58P/SqzKys=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-  ];
-
-  buildInputs = [
-    ncurses
-  ];
-
-  strictDeps = true;
-
-  postInstall = ''
-    mv $out/bin/ksh $out/bin/loksh
-    mv $out/share/man/man1/ksh.1 $out/share/man/man1/loksh.1
-    mv $out/share/man/man1/sh.1 $out/share/man/man1/loksh-sh.1
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/dimkr/loksh";
-    description = "Linux port of OpenBSD's ksh";
-    longDescription = ''
-      loksh is a Linux port of OpenBSD's ksh.
-
-      Unlike other ports of ksh, loksh targets only one platform, follows
-      upstream closely and keeps changes to a minimum. loksh does not add any
-      extra features; this reduces the risk of introducing security
-      vulnerabilities and makes loksh a good fit for resource-constrained
-      systems.
-    '';
-    license = licenses.publicDomain;
-    maintainers = with maintainers; [ cameronnemo ];
-    platforms = platforms.linux;
-  };
-
-  passthru = {
-    shellPath = "/bin/loksh";
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9a175ec31f19..d969e06e809f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15426,8 +15426,6 @@ with pkgs;
 
   oksh = callPackage ../shells/oksh { };
 
-  loksh = callPackage ../shells/loksh { };
-
   scponly = callPackage ../shells/scponly { };
 
   rush = callPackage ../shells/rush { };
