From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: use src.name in sourceRoot
Date: Mon, 03 Mar 2025 04:25:47 +0000
Message-ID: <386589.patch.2aab1fc0c388@nixpkgs.nixlore.dev>
In-Reply-To: <386589@nixpkgs.nixlore.dev>
References: <386589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386589/commits/2aab1fc0c38857f964cb50c6c147d1f2f4ce9096
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/scripts/mpv-image-viewer.nix      | 2 +-
 pkgs/by-name/au/authentik/package.nix                         | 4 ++--
 pkgs/by-name/bi/bitbox/package.nix                            | 2 +-
 pkgs/by-name/gi/gitaly/git.nix                                | 2 +-
 pkgs/by-name/oh/oh-my-posh/package.nix                        | 2 +-
 pkgs/by-name/op/openfortivpn-webview-qt/package.nix           | 2 +-
 pkgs/by-name/us/usbkvm/package.nix                            | 2 +-
 pkgs/by-name/ze/zerotierone/package.nix                       | 2 +-
 .../python-modules/microsoft-kiota-abstractions/default.nix   | 2 +-
 .../microsoft-kiota-authentication-azure/default.nix          | 2 +-
 .../python-modules/microsoft-kiota-http/default.nix           | 2 +-
 .../microsoft-kiota-serialization-form/default.nix            | 2 +-
 .../microsoft-kiota-serialization-json/default.nix            | 2 +-
 .../microsoft-kiota-serialization-multipart/default.nix       | 2 +-
 .../microsoft-kiota-serialization-text/default.nix            | 2 +-
 pkgs/development/python-modules/pyobjc-core/default.nix       | 2 +-
 .../python-modules/pyobjc-framework-Cocoa/default.nix         | 2 +-
 pkgs/os-specific/linux/ajantv2/default.nix                    | 2 +-
 18 files changed, 19 insertions(+), 19 deletions(-)

diff --git a/pkgs/applications/video/mpv/scripts/mpv-image-viewer.nix b/pkgs/applications/video/mpv/scripts/mpv-image-viewer.nix
index 9527ed2c651f..a0a3dc97e7cd 100644
--- a/pkgs/applications/video/mpv/scripts/mpv-image-viewer.nix
+++ b/pkgs/applications/video/mpv/scripts/mpv-image-viewer.nix
@@ -18,7 +18,7 @@ let
           hash = "sha256-VwIL1529CW9MLK4N9jHHddSSZD5RsJ5bWGWqGJ751C0=";
         };
 
-        sourceRoot = "source/scripts";
+        sourceRoot = "${self.src.name}/scripts";
 
         passthru = {
           updateScript = unstableGitUpdater { };
diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
index 1d7420598522..4832148e226d 100644
--- a/pkgs/by-name/au/authentik/package.nix
+++ b/pkgs/by-name/au/authentik/package.nix
@@ -43,7 +43,7 @@ let
     pname = "authentik-website-deps";
     inherit src version meta;
 
-    sourceRoot = "source/website";
+    sourceRoot = "${src.name}/website";
 
     outputHash = "sha256-AnQpjCoCTzm28Wl/t3YHx0Kl0CuMHL2OgRjRB1Trrsw=";
     outputHashMode = "recursive";
@@ -75,7 +75,7 @@ let
       substituteInPlace package.json --replace-fail 'cross-env ' ""
     '';
 
-    sourceRoot = "source/website";
+    sourceRoot = "${src.name}/website";
 
     buildPhase = ''
       runHook preBuild
diff --git a/pkgs/by-name/bi/bitbox/package.nix b/pkgs/by-name/bi/bitbox/package.nix
index 95924f254bbb..963e65c689d3 100644
--- a/pkgs/by-name/bi/bitbox/package.nix
+++ b/pkgs/by-name/bi/bitbox/package.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
     pname = "bitbox-web";
     inherit version;
     inherit src;
-    sourceRoot = "source/frontends/web";
+    sourceRoot = "${src.name}/frontends/web";
     npmDepsHash = "sha256-eazc3OIusY8cbaF8RJOrVcyWPQexcz6lZYLLCpB1mHc=";
     installPhase = "cp -r build $out";
   };
diff --git a/pkgs/by-name/gi/gitaly/git.nix b/pkgs/by-name/gi/gitaly/git.nix
index 654c710d0da8..4d3cc70d938e 100644
--- a/pkgs/by-name/gi/gitaly/git.nix
+++ b/pkgs/by-name/gi/gitaly/git.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
     echo -n 'v${version} DEVELOPER=1 DEVOPTS=no-error USE_LIBPCRE=YesPlease NO_PERL=YesPlease NO_EXPAT=YesPlease NO_TCLTK=YesPlease NO_GETTEXT=YesPlease NO_PYTHON=YesPlease' > source/_build/deps/git-distribution.version
     echo -n 'v${version}' > source/_build/deps/git-distribution/version
   '';
-  sourceRoot = "source";
+  sourceRoot = src.name;
 
   buildFlags = [ "git" ];
 
diff --git a/pkgs/by-name/oh/oh-my-posh/package.nix b/pkgs/by-name/oh/oh-my-posh/package.nix
index 4940574315d4..d2751685ca6f 100644
--- a/pkgs/by-name/oh/oh-my-posh/package.nix
+++ b/pkgs/by-name/oh/oh-my-posh/package.nix
@@ -19,7 +19,7 @@ buildGoModule rec {
 
   vendorHash = "sha256-bOjIwBPxu/BfRaAcZTXf4xCGvVXnumb2++JZTx7ZG1s=";
 
-  sourceRoot = "source/src";
+  sourceRoot = "${src.name}/src";
 
   nativeBuildInputs = [
     installShellFiles
diff --git a/pkgs/by-name/op/openfortivpn-webview-qt/package.nix b/pkgs/by-name/op/openfortivpn-webview-qt/package.nix
index 59e8a2576a6e..b51ecd5d7755 100644
--- a/pkgs/by-name/op/openfortivpn-webview-qt/package.nix
+++ b/pkgs/by-name/op/openfortivpn-webview-qt/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
     rev = "v${version}-electron";
     hash = "sha256-jGDCFdqRfnYwUgVs3KO1pDr52JgkYVRHi2KvABaZFl4=";
   };
-  sourceRoot = "source/openfortivpn-webview-qt";
+  sourceRoot = "${src.name}/openfortivpn-webview-qt";
 
   nativeBuildInputs = [
     qt6Packages.wrapQtAppsHook
diff --git a/pkgs/by-name/us/usbkvm/package.nix b/pkgs/by-name/us/usbkvm/package.nix
index f24a2d707a04..3d6988eaffac 100644
--- a/pkgs/by-name/us/usbkvm/package.nix
+++ b/pkgs/by-name/us/usbkvm/package.nix
@@ -28,7 +28,7 @@ let
     inherit version;
 
     inherit src;
-    sourceRoot = "source/ms-tools";
+    sourceRoot = "${src.name}/ms-tools";
     vendorHash = null; # dependencies are vendored in the release tarball
 
     buildInputs = [
diff --git a/pkgs/by-name/ze/zerotierone/package.nix b/pkgs/by-name/ze/zerotierone/package.nix
index cf39cf4c7cf0..e6c74f488de1 100644
--- a/pkgs/by-name/ze/zerotierone/package.nix
+++ b/pkgs/by-name/ze/zerotierone/package.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation {
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit src;
-    sourceRoot = "source/rustybits";
+    sourceRoot = "${src.name}/rustybits";
     hash = "sha256-CSpm4zBWKhcrM/KXGU6/51NSQ6hzpT44D2J+QETBtpQ=";
 
     # REMOVEME when https://github.com/NixOS/nixpkgs/pull/300532 is merged
diff --git a/pkgs/development/python-modules/microsoft-kiota-abstractions/default.nix b/pkgs/development/python-modules/microsoft-kiota-abstractions/default.nix
index 84012235da7f..2abb98854bdf 100644
--- a/pkgs/development/python-modules/microsoft-kiota-abstractions/default.nix
+++ b/pkgs/development/python-modules/microsoft-kiota-abstractions/default.nix
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     hash = "sha256-FUfVkJbpD0X7U7DPzyoh+84Bk7C07iLT9dmbUeliFu8=";
   };
 
-  sourceRoot = "source/packages/abstractions/";
+  sourceRoot = "${src.name}/packages/abstractions/";
 
   build-system = [ poetry-core ];
 
diff --git a/pkgs/development/python-modules/microsoft-kiota-authentication-azure/default.nix b/pkgs/development/python-modules/microsoft-kiota-authentication-azure/default.nix
index b90aac7a5bde..49a6c420de00 100644
--- a/pkgs/development/python-modules/microsoft-kiota-authentication-azure/default.nix
+++ b/pkgs/development/python-modules/microsoft-kiota-authentication-azure/default.nix
@@ -28,7 +28,7 @@ buildPythonPackage rec {
     hash = "sha256-FUfVkJbpD0X7U7DPzyoh+84Bk7C07iLT9dmbUeliFu8=";
   };
 
-  sourceRoot = "source/packages/authentication/azure/";
+  sourceRoot = "${src.name}/packages/authentication/azure/";
 
   build-system = [ poetry-core ];
 
diff --git a/pkgs/development/python-modules/microsoft-kiota-http/default.nix b/pkgs/development/python-modules/microsoft-kiota-http/default.nix
index 3134ce73404f..dd0eb55a7dbb 100644
--- a/pkgs/development/python-modules/microsoft-kiota-http/default.nix
+++ b/pkgs/development/python-modules/microsoft-kiota-http/default.nix
@@ -28,7 +28,7 @@ buildPythonPackage rec {
     hash = "sha256-FUfVkJbpD0X7U7DPzyoh+84Bk7C07iLT9dmbUeliFu8=";
   };
 
-  sourceRoot = "source/packages/http/httpx/";
+  sourceRoot = "${src.name}/packages/http/httpx/";
 
   build-system = [ poetry-core ];
 
diff --git a/pkgs/development/python-modules/microsoft-kiota-serialization-form/default.nix b/pkgs/development/python-modules/microsoft-kiota-serialization-form/default.nix
index f0ee6795a957..3436f98d41e6 100644
--- a/pkgs/development/python-modules/microsoft-kiota-serialization-form/default.nix
+++ b/pkgs/development/python-modules/microsoft-kiota-serialization-form/default.nix
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     hash = "sha256-FUfVkJbpD0X7U7DPzyoh+84Bk7C07iLT9dmbUeliFu8=";
   };
 
-  sourceRoot = "source/packages/serialization/form/";
+  sourceRoot = "${src.name}/packages/serialization/form/";
 
   build-system = [ poetry-core ];
 
diff --git a/pkgs/development/python-modules/microsoft-kiota-serialization-json/default.nix b/pkgs/development/python-modules/microsoft-kiota-serialization-json/default.nix
index 1aa456403807..d7aef7c3100e 100644
--- a/pkgs/development/python-modules/microsoft-kiota-serialization-json/default.nix
+++ b/pkgs/development/python-modules/microsoft-kiota-serialization-json/default.nix
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     hash = "sha256-FUfVkJbpD0X7U7DPzyoh+84Bk7C07iLT9dmbUeliFu8=";
   };
 
-  sourceRoot = "source/packages/serialization/json/";
+  sourceRoot = "${src.name}/packages/serialization/json/";
 
   build-system = [ poetry-core ];
 
diff --git a/pkgs/development/python-modules/microsoft-kiota-serialization-multipart/default.nix b/pkgs/development/python-modules/microsoft-kiota-serialization-multipart/default.nix
index 54f9fb76d560..eee939de8263 100644
--- a/pkgs/development/python-modules/microsoft-kiota-serialization-multipart/default.nix
+++ b/pkgs/development/python-modules/microsoft-kiota-serialization-multipart/default.nix
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     hash = "sha256-FUfVkJbpD0X7U7DPzyoh+84Bk7C07iLT9dmbUeliFu8=";
   };
 
-  sourceRoot = "source/packages/serialization/multipart/";
+  sourceRoot = "${src.name}/packages/serialization/multipart/";
 
   build-system = [ poetry-core ];
 
diff --git a/pkgs/development/python-modules/microsoft-kiota-serialization-text/default.nix b/pkgs/development/python-modules/microsoft-kiota-serialization-text/default.nix
index 25cfd055ac04..4fc7fb84b474 100644
--- a/pkgs/development/python-modules/microsoft-kiota-serialization-text/default.nix
+++ b/pkgs/development/python-modules/microsoft-kiota-serialization-text/default.nix
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     hash = "sha256-FUfVkJbpD0X7U7DPzyoh+84Bk7C07iLT9dmbUeliFu8=";
   };
 
-  sourceRoot = "source/packages/serialization/text/";
+  sourceRoot = "${src.name}/packages/serialization/text/";
 
   build-system = [ poetry-core ];
 
diff --git a/pkgs/development/python-modules/pyobjc-core/default.nix b/pkgs/development/python-modules/pyobjc-core/default.nix
index 5dd7959940ca..4f5c0f3a1e13 100644
--- a/pkgs/development/python-modules/pyobjc-core/default.nix
+++ b/pkgs/development/python-modules/pyobjc-core/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     hash = "sha256-RhB0Ht6vyDxYwDGS+A9HZL9ySIjWlhdB4S+gHxvQQBg=";
   };
 
-  sourceRoot = "source/pyobjc-core";
+  sourceRoot = "${src.name}/pyobjc-core";
 
   build-system = [ setuptools ];
 
diff --git a/pkgs/development/python-modules/pyobjc-framework-Cocoa/default.nix b/pkgs/development/python-modules/pyobjc-framework-Cocoa/default.nix
index 004757337266..e6904460f4d1 100644
--- a/pkgs/development/python-modules/pyobjc-framework-Cocoa/default.nix
+++ b/pkgs/development/python-modules/pyobjc-framework-Cocoa/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     hash = "sha256-RhB0Ht6vyDxYwDGS+A9HZL9ySIjWlhdB4S+gHxvQQBg=";
   };
 
-  sourceRoot = "source/pyobjc-framework-Cocoa";
+  sourceRoot = "${src.name}/pyobjc-framework-Cocoa";
 
   build-system = [ setuptools ];
 
diff --git a/pkgs/os-specific/linux/ajantv2/default.nix b/pkgs/os-specific/linux/ajantv2/default.nix
index 47f13f70732f..ba298dc278ee 100644
--- a/pkgs/os-specific/linux/ajantv2/default.nix
+++ b/pkgs/os-specific/linux/ajantv2/default.nix
@@ -7,7 +7,7 @@ stdenv.mkDerivation {
   name = "ajantv2-module-${libajantv2.version}-${kernel.version}";
 
   inherit (libajantv2) src;
-  sourceRoot = "source/driver/linux";
+  sourceRoot = "${libajantv2.src.name}/driver/linux";
 
   hardeningDisable = [ "pic" ];
 
