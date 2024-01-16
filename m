From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] prevo*: move to pkgs/by-name
Date: Tue, 16 Jan 2024 08:26:48 +0000
Message-ID: <281284.patch.3172e7f8647f@nixpkgs.nixlore.dev>
In-Reply-To: <281284@nixpkgs.nixlore.dev>
References: <281284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281284/commits/3172e7f8647fd7004aa2602955e4b669e4708c63
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/prevo/data.nix    | 41 ------------------------
 pkgs/applications/misc/prevo/default.nix | 27 ----------------
 pkgs/applications/misc/prevo/tools.nix   | 38 ----------------------
 pkgs/by-name/pr/prevo-data/package.nix   | 41 ++++++++++++++++++++++++
 pkgs/by-name/pr/prevo-tools/package.nix  | 38 ++++++++++++++++++++++
 pkgs/by-name/pr/prevo/package.nix        | 27 ++++++++++++++++
 pkgs/top-level/all-packages.nix          |  4 ---
 7 files changed, 106 insertions(+), 110 deletions(-)
 delete mode 100644 pkgs/applications/misc/prevo/data.nix
 delete mode 100644 pkgs/applications/misc/prevo/default.nix
 delete mode 100644 pkgs/applications/misc/prevo/tools.nix
 create mode 100644 pkgs/by-name/pr/prevo-data/package.nix
 create mode 100644 pkgs/by-name/pr/prevo-tools/package.nix
 create mode 100644 pkgs/by-name/pr/prevo/package.nix

diff --git a/pkgs/applications/misc/prevo/data.nix b/pkgs/applications/misc/prevo/data.nix
deleted file mode 100644
index efd19d7745ca..000000000000
--- a/pkgs/applications/misc/prevo/data.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, prevo-tools }:
-
-stdenv.mkDerivation rec {
-  pname = "prevo-data";
-  version = "2020-03-08";
-
-  src = fetchFromGitHub {
-    owner = "bpeel";
-    repo = "revo";
-    rev = "1e8d7197c0bc831e2127909e77e64dfc26906bdd";
-    sha256 = "1ldhzpi3d5cbssv8r7acsn7qwxcl8qpqi8ywpsp7cbgx3w7hhkyz";
-  };
-
-  nativeBuildInputs = [ prevo-tools ];
-
-  dontUnpack = true;
-
-  buildPhase = ''
-    prevodb -s -i $src -o prevo.db
-  '';
-
-  installPhase = ''
-    mkdir -p $out/share/prevo
-    cp prevo.db $out/share/prevo/
-  '';
-
-  meta = with lib; {
-    description =
-      "data for offline version of the Esperanto dictionary Reta Vortaro";
-    longDescription = ''
-      PReVo is the "portable" ReVo, i.e., the offline version
-      of the Esperanto dictionary Reta Vortaro.
-
-      This package provides the ReVo database for the prevo command line application.
-    '';
-    homepage = "https://github.com/bpeel/revo";
-    license = licenses.gpl2Only;
-    maintainers = [ maintainers.das-g ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/applications/misc/prevo/default.nix b/pkgs/applications/misc/prevo/default.nix
deleted file mode 100644
index 45f5889d4d5d..000000000000
--- a/pkgs/applications/misc/prevo/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ lib, symlinkJoin, prevo-tools, prevo-data, makeWrapper }:
-
-symlinkJoin rec {
-  name = "prevo-${version}";
-  inherit (prevo-tools) version;
-
-  paths = [ prevo-tools ];
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  postBuild = ''
-    wrapProgram $out/bin/prevo \
-      --prefix XDG_DATA_DIRS : "${prevo-data}/share"
-  '';
-
-  meta = with lib; {
-    description = "offline version of the Esperanto dictionary Reta Vortaro";
-    longDescription = ''
-      PReVo is the "portable" ReVo, i.e., the offline version
-      of the Esperanto dictionary Reta Vortaro.
-    '';
-    homepage = "https://github.com/bpeel/prevodb";
-    license = licenses.gpl2Only;
-    maintainers = [ maintainers.das-g ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/applications/misc/prevo/tools.nix b/pkgs/applications/misc/prevo/tools.nix
deleted file mode 100644
index 508f085bb44b..000000000000
--- a/pkgs/applications/misc/prevo/tools.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, autoreconfHook, pkg-config, glib, expat
-, installShellFiles }:
-
-stdenv.mkDerivation rec {
-  pname = "prevo-tools";
-  version = "0.2";
-
-  src = fetchFromGitHub {
-    owner = "bpeel";
-    repo = "prevodb";
-    rev = version;
-    sha256 = "1fyrc4g9qdq04nxs4g8x0krxfani5xady6v9m0qfqpbh4xk2ry2d";
-  };
-
-  nativeBuildInputs = [ autoreconfHook pkg-config installShellFiles ];
-  buildInputs = [ glib expat ];
-
-  postInstall = ''
-    installShellCompletion --bash src/prevo-completion
-  '';
-
-  meta = with lib; {
-    description =
-      "CLI tools for the offline version of the Esperanto dictionary Reta Vortaro";
-    longDescription = ''
-      PReVo is the "portable" ReVo, i.e., the offline version
-      of the Esperanto dictionary Reta Vortaro.
-
-      This package provides the command line application prevo to query a local
-      ReVo database, as well as the command line tool revodb to create such a
-      database for this application or for the Android app of the same name.
-    '';
-    homepage = "https://github.com/bpeel/prevodb";
-    license = licenses.gpl2Only;
-    maintainers = [ maintainers.das-g ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/pr/prevo-data/package.nix b/pkgs/by-name/pr/prevo-data/package.nix
new file mode 100644
index 000000000000..efd19d7745ca
--- /dev/null
+++ b/pkgs/by-name/pr/prevo-data/package.nix
@@ -0,0 +1,41 @@
+{ lib, stdenv, fetchFromGitHub, prevo-tools }:
+
+stdenv.mkDerivation rec {
+  pname = "prevo-data";
+  version = "2020-03-08";
+
+  src = fetchFromGitHub {
+    owner = "bpeel";
+    repo = "revo";
+    rev = "1e8d7197c0bc831e2127909e77e64dfc26906bdd";
+    sha256 = "1ldhzpi3d5cbssv8r7acsn7qwxcl8qpqi8ywpsp7cbgx3w7hhkyz";
+  };
+
+  nativeBuildInputs = [ prevo-tools ];
+
+  dontUnpack = true;
+
+  buildPhase = ''
+    prevodb -s -i $src -o prevo.db
+  '';
+
+  installPhase = ''
+    mkdir -p $out/share/prevo
+    cp prevo.db $out/share/prevo/
+  '';
+
+  meta = with lib; {
+    description =
+      "data for offline version of the Esperanto dictionary Reta Vortaro";
+    longDescription = ''
+      PReVo is the "portable" ReVo, i.e., the offline version
+      of the Esperanto dictionary Reta Vortaro.
+
+      This package provides the ReVo database for the prevo command line application.
+    '';
+    homepage = "https://github.com/bpeel/revo";
+    license = licenses.gpl2Only;
+    maintainers = [ maintainers.das-g ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/pr/prevo-tools/package.nix b/pkgs/by-name/pr/prevo-tools/package.nix
new file mode 100644
index 000000000000..508f085bb44b
--- /dev/null
+++ b/pkgs/by-name/pr/prevo-tools/package.nix
@@ -0,0 +1,38 @@
+{ lib, stdenv, fetchFromGitHub, autoreconfHook, pkg-config, glib, expat
+, installShellFiles }:
+
+stdenv.mkDerivation rec {
+  pname = "prevo-tools";
+  version = "0.2";
+
+  src = fetchFromGitHub {
+    owner = "bpeel";
+    repo = "prevodb";
+    rev = version;
+    sha256 = "1fyrc4g9qdq04nxs4g8x0krxfani5xady6v9m0qfqpbh4xk2ry2d";
+  };
+
+  nativeBuildInputs = [ autoreconfHook pkg-config installShellFiles ];
+  buildInputs = [ glib expat ];
+
+  postInstall = ''
+    installShellCompletion --bash src/prevo-completion
+  '';
+
+  meta = with lib; {
+    description =
+      "CLI tools for the offline version of the Esperanto dictionary Reta Vortaro";
+    longDescription = ''
+      PReVo is the "portable" ReVo, i.e., the offline version
+      of the Esperanto dictionary Reta Vortaro.
+
+      This package provides the command line application prevo to query a local
+      ReVo database, as well as the command line tool revodb to create such a
+      database for this application or for the Android app of the same name.
+    '';
+    homepage = "https://github.com/bpeel/prevodb";
+    license = licenses.gpl2Only;
+    maintainers = [ maintainers.das-g ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/pr/prevo/package.nix b/pkgs/by-name/pr/prevo/package.nix
new file mode 100644
index 000000000000..45f5889d4d5d
--- /dev/null
+++ b/pkgs/by-name/pr/prevo/package.nix
@@ -0,0 +1,27 @@
+{ lib, symlinkJoin, prevo-tools, prevo-data, makeWrapper }:
+
+symlinkJoin rec {
+  name = "prevo-${version}";
+  inherit (prevo-tools) version;
+
+  paths = [ prevo-tools ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postBuild = ''
+    wrapProgram $out/bin/prevo \
+      --prefix XDG_DATA_DIRS : "${prevo-data}/share"
+  '';
+
+  meta = with lib; {
+    description = "offline version of the Esperanto dictionary Reta Vortaro";
+    longDescription = ''
+      PReVo is the "portable" ReVo, i.e., the offline version
+      of the Esperanto dictionary Reta Vortaro.
+    '';
+    homepage = "https://github.com/bpeel/prevodb";
+    license = licenses.gpl2Only;
+    maintainers = [ maintainers.das-g ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bdfb60fec1fa..ee68a67ded05 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34113,10 +34113,6 @@ with pkgs;
     jre = openjdk17;
   };
 
-  prevo = callPackage ../applications/misc/prevo { };
-  prevo-data = callPackage ../applications/misc/prevo/data.nix { };
-  prevo-tools = callPackage ../applications/misc/prevo/tools.nix { };
-
   psi-notify = callPackage ../applications/misc/psi-notify { };
 
   ptex = callPackage ../development/libraries/ptex { };
