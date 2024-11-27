From: "onahp" <qbit.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix(nixpkgs-vet): applying recommended changes from ci
Date: Wed, 27 Nov 2024 13:57:11 +0000
Message-ID: <359586.patch.9adf5340022a@nixpkgs.nixlore.dev>
In-Reply-To: <359586@nixpkgs.nixlore.dev>
References: <359586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359586/commits/9adf5340022a2c02fcb19b029f4680777d8cc8b8
X-GitHub-Login: sernl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/filen/cli.nix | 85 ----------------------
 pkgs/by-name/fi/filen-cli/package.nix      | 85 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 -
 3 files changed, 85 insertions(+), 87 deletions(-)
 delete mode 100644 pkgs/applications/networking/filen/cli.nix
 create mode 100644 pkgs/by-name/fi/filen-cli/package.nix

diff --git a/pkgs/applications/networking/filen/cli.nix b/pkgs/applications/networking/filen/cli.nix
deleted file mode 100644
index 05312e96de40..000000000000
--- a/pkgs/applications/networking/filen/cli.nix
+++ /dev/null
@@ -1,85 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  file,
-}:
-
-stdenv.mkDerivation rec {
-  owner = "FilenCloudDienste";
-  pname = "filen-cli";
-  version = "0.0.19";
-
-  # Define platform-specific source URL
-  src =
-    if stdenv.hostPlatform.system == "x86_64-linux" then
-      fetchurl {
-        url = "https://github.com/${owner}/${pname}/releases/download/v${version}/${pname}-v${version}-linux-x64";
-        sha256 = "sha256-8y58HV82uDGhHDziCyhwcHaecactY331Ztbw+uq7oh4=";
-      }
-    else if stdenv.hostPlatform.system == "aarch64-linux" then
-      fetchurl {
-        url = "https://github.com/${owner}/${pname}/releases/download/v${version}/${pname}-v${version}-linux-arm64";
-        sha256 = "sha256-Ee8MnwTKlHvZzK7PHoE9xft4WeeAw9qTnjk/1dcyhMY=";
-      }
-
-    else if stdenv.hostPlatform.system == "x86_64-darwin" then
-      fetchurl {
-        url = "https://github.com/${owner}/${pname}/releases/download/v${version}/${pname}-v${version}-macos-x64";
-        sha256 = "sha256-J721M6VE74iZYavp9VpzpMQSMsBB4fAlu7djgceMWE4=";
-      }
-
-    else if stdenv.hostPlatform.system == "x86_64-windows" then
-      fetchurl {
-        url = "https://github.com/${owner}/${pname}/releases/download/v${version}/${pname}-v${version}-win-x64";
-        sha256 = "sha256-ra2qbveLypV2ztDobhhOSneD3ORkuCqNy7i0k6K/7yg=";
-      }
-
-    else
-      throw "Unsupported platform: ${stdenv.hostPlatform.system}";
-
-  buildInputs = [ file ];
-  doCheck = false;
-
-  unpackPhase = ":";
-  configurePhase = ":";
-
-  # create relevant dir for single binary
-  buildPhase = # bash
-    ''
-      mkdir -p $out/bin
-    '';
-
-  # install built-in artifacts into $out
-  installPhase = # bash
-    ''
-      cp $src $out/bin/${pname}
-      chmod +x $out/bin/${pname}
-    '';
-
-  fixupPhase = ":";
-
-  # verify the installed files
-  installCheckPhase = # bash
-    ''
-      ls -al $out/bin/
-      ${file} $out/bin/${pname}
-    '';
-
-  meta = with lib; {
-    description = "A headless CLI that provides a set of useful tools for interacting with Filen cloud storage securely";
-    longDescription = ''
-      The filen-cli is a fully featured CLI that gives you access to your files using an interactive
-      and scriptable CLI in a headless environment. Perfect for advanced users who want more control
-      over their data from the terminal. Features include:
-        - WebDAV and S3
-        - Network drive mounting
-        - Fast file management like 'ls', 'mv' and many more.
-    '';
-    homepage = "https://filen.io";
-    license = licenses.agpl3Only;
-    mainProgram = "filen-cli";
-    platforms = platforms.unix;
-    maintainers = [ maintainers.onahp ];
-  };
-}
diff --git a/pkgs/by-name/fi/filen-cli/package.nix b/pkgs/by-name/fi/filen-cli/package.nix
new file mode 100644
index 000000000000..05312e96de40
--- /dev/null
+++ b/pkgs/by-name/fi/filen-cli/package.nix
@@ -0,0 +1,85 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  file,
+}:
+
+stdenv.mkDerivation rec {
+  owner = "FilenCloudDienste";
+  pname = "filen-cli";
+  version = "0.0.19";
+
+  # Define platform-specific source URL
+  src =
+    if stdenv.hostPlatform.system == "x86_64-linux" then
+      fetchurl {
+        url = "https://github.com/${owner}/${pname}/releases/download/v${version}/${pname}-v${version}-linux-x64";
+        sha256 = "sha256-8y58HV82uDGhHDziCyhwcHaecactY331Ztbw+uq7oh4=";
+      }
+    else if stdenv.hostPlatform.system == "aarch64-linux" then
+      fetchurl {
+        url = "https://github.com/${owner}/${pname}/releases/download/v${version}/${pname}-v${version}-linux-arm64";
+        sha256 = "sha256-Ee8MnwTKlHvZzK7PHoE9xft4WeeAw9qTnjk/1dcyhMY=";
+      }
+
+    else if stdenv.hostPlatform.system == "x86_64-darwin" then
+      fetchurl {
+        url = "https://github.com/${owner}/${pname}/releases/download/v${version}/${pname}-v${version}-macos-x64";
+        sha256 = "sha256-J721M6VE74iZYavp9VpzpMQSMsBB4fAlu7djgceMWE4=";
+      }
+
+    else if stdenv.hostPlatform.system == "x86_64-windows" then
+      fetchurl {
+        url = "https://github.com/${owner}/${pname}/releases/download/v${version}/${pname}-v${version}-win-x64";
+        sha256 = "sha256-ra2qbveLypV2ztDobhhOSneD3ORkuCqNy7i0k6K/7yg=";
+      }
+
+    else
+      throw "Unsupported platform: ${stdenv.hostPlatform.system}";
+
+  buildInputs = [ file ];
+  doCheck = false;
+
+  unpackPhase = ":";
+  configurePhase = ":";
+
+  # create relevant dir for single binary
+  buildPhase = # bash
+    ''
+      mkdir -p $out/bin
+    '';
+
+  # install built-in artifacts into $out
+  installPhase = # bash
+    ''
+      cp $src $out/bin/${pname}
+      chmod +x $out/bin/${pname}
+    '';
+
+  fixupPhase = ":";
+
+  # verify the installed files
+  installCheckPhase = # bash
+    ''
+      ls -al $out/bin/
+      ${file} $out/bin/${pname}
+    '';
+
+  meta = with lib; {
+    description = "A headless CLI that provides a set of useful tools for interacting with Filen cloud storage securely";
+    longDescription = ''
+      The filen-cli is a fully featured CLI that gives you access to your files using an interactive
+      and scriptable CLI in a headless environment. Perfect for advanced users who want more control
+      over their data from the terminal. Features include:
+        - WebDAV and S3
+        - Network drive mounting
+        - Fast file management like 'ls', 'mv' and many more.
+    '';
+    homepage = "https://filen.io";
+    license = licenses.agpl3Only;
+    mainProgram = "filen-cli";
+    platforms = platforms.unix;
+    maintainers = [ maintainers.onahp ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ea0740e236ad..4b6419813241 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15669,8 +15669,6 @@ with pkgs;
 
   dropbox-cli = callPackage ../applications/networking/dropbox/cli.nix { };
 
-  filen-cli = callPackage ../applications/networking/filen/cli.nix { };
-
   maestral = with python3Packages; toPythonApplication maestral;
 
   maestral-gui = qt6Packages.callPackage ../applications/networking/maestral-qt { };
