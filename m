From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] orthanc-plugin-dicomweb: init at 1.18
Date: Wed, 19 Mar 2025 19:36:06 +0000
Message-ID: <391361.patch.b49b2351a30f@nixpkgs.nixlore.dev>
In-Reply-To: <391361@nixpkgs.nixlore.dev>
References: <391361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391361/commits/b49b2351a30fa73fc34084e0c4abe72257e9dc59
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...-orthanc-framework-headers-detection.patch |  16 +++
 .../or/orthanc-plugin-dicomweb/package.nix    | 106 ++++++++++++++++++
 2 files changed, 122 insertions(+)
 create mode 100644 pkgs/by-name/or/orthanc-plugin-dicomweb/fix-orthanc-framework-headers-detection.patch
 create mode 100644 pkgs/by-name/or/orthanc-plugin-dicomweb/package.nix

diff --git a/pkgs/by-name/or/orthanc-plugin-dicomweb/fix-orthanc-framework-headers-detection.patch b/pkgs/by-name/or/orthanc-plugin-dicomweb/fix-orthanc-framework-headers-detection.patch
new file mode 100644
index 000000000000..87c92ed94d1b
--- /dev/null
+++ b/pkgs/by-name/or/orthanc-plugin-dicomweb/fix-orthanc-framework-headers-detection.patch
@@ -0,0 +1,16 @@
+diff -r ad41d16f36b1 Resources/Orthanc/CMake/DownloadOrthancFramework.cmake
+--- a/Resources/Orthanc/CMake/DownloadOrthancFramework.cmake	Fri Jan 17 12:24:54 2025 +0100
++++ b/Resources/Orthanc/CMake/DownloadOrthancFramework.cmake	Thu Mar 20 17:45:59 2025 +0100
+@@ -552,9 +552,10 @@
+     set(ORTHANC_FRAMEWORK_INCLUDE_DIR ${ORTHANC_FRAMEWORK_ROOT})
+   else()
+     find_path(ORTHANC_FRAMEWORK_INCLUDE_DIR OrthancFramework.h
+-      /usr/include/orthanc-framework
+-      /usr/local/include/orthanc-framework
++      /usr/
++      /usr/local/
+       ${ORTHANC_FRAMEWORK_ROOT}
++      PATH_SUFFIXES include include/orthanc-framework
+       )
+   endif()
+ 
diff --git a/pkgs/by-name/or/orthanc-plugin-dicomweb/package.nix b/pkgs/by-name/or/orthanc-plugin-dicomweb/package.nix
new file mode 100644
index 000000000000..160d7bb47949
--- /dev/null
+++ b/pkgs/by-name/or/orthanc-plugin-dicomweb/package.nix
@@ -0,0 +1,106 @@
+{
+  lib,
+  stdenv,
+  fetchhg,
+  fetchurl,
+  orthanc,
+  cmake,
+  python3,
+  unzip,
+  gtest,
+  jsoncpp,
+  boost,
+  pugixml,
+  libuuid,
+  zlib,
+  pkg-config,
+}:
+
+let
+  bootstrap = fetchurl {
+    url = "https://orthanc.uclouvain.be/downloads/third-party-downloads/bootstrap-5.3.3.zip";
+    hash = "sha256-VdfxznlQQK+4MR3wnSnQ00ZIQAweqrstCi7SIWs9sF0=";
+  };
+  vuejs = fetchurl {
+    url = "https://orthanc.uclouvain.be/downloads/third-party-downloads/dicom-web/vuejs-2.6.10.tar.gz";
+    hash = "sha256-49kAzZJmtb7Zu21XX8mrZ4fnnnrSHAHuEne/9UUxIfI=";
+  };
+  axios = fetchurl {
+    url = "https://orthanc.uclouvain.be/downloads/third-party-downloads/dicom-web/axios-0.19.0.tar.gz";
+    hash = "sha256-KVd8YIWwkLTkqZOS/N1YL7a7y0myqvLMe3+jh0Ups4A=";
+  };
+  font-awesome = fetchurl {
+    url = "https://orthanc.uclouvain.be/downloads/third-party-downloads/dicom-web/Font-Awesome-4.7.0.tar.gz";
+    hash = "sha256-3lEroOHerTgrv843LN50s/GJcdh2//tjXukzPw2wXUM=";
+  };
+  babel-polyfill = fetchurl {
+    url = "https://orthanc.uclouvain.be/downloads/third-party-downloads/dicom-web/babel-polyfill-6.26.0.min.js.gz";
+    hash = "sha256-CH09LWISr7QY9QSRhY9/BVy1Te+2NR1sXQCPZioqlcI=";
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "orthanc-plugin-dicomweb";
+  version = "1.18";
+
+  src = fetchhg {
+    url = "https://orthanc.uclouvain.be/hg/orthanc-dicomweb/";
+    rev = "OrthancDicomWeb-${finalAttrs.version}";
+    hash = "sha256-ee271Fcu8yi1gZpTWrCuqhsBdFcPR/JK/fsnJg8PwIc=";
+  };
+
+  patches = [
+    # Fix Orthanc Framework headers files detection
+    ./fix-orthanc-framework-headers-detection.patch
+  ];
+
+  postPatch = ''
+    mkdir -p ThirdPartyDownloads
+    ln -s ${bootstrap} ThirdPartyDownloads/bootstrap-5.3.3.zip
+    ln -s ${vuejs} ThirdPartyDownloads/vuejs-2.6.10.tar.gz
+    ln -s ${axios} ThirdPartyDownloads/axios-0.19.0.tar.gz
+    ln -s ${font-awesome} ThirdPartyDownloads/Font-Awesome-4.7.0.tar.gz
+    ln -s ${babel-polyfill} ThirdPartyDownloads/babel-polyfill-6.26.0.min.js.gz
+  '';
+
+  SourceRoot = "${finalAttrs.src.name}/Build";
+
+  nativeBuildInputs = [
+    cmake
+    python3
+    unzip
+  ];
+
+  buildInputs = [
+    orthanc
+    orthanc.framework
+    jsoncpp
+    boost
+    gtest
+    libuuid
+    pugixml
+    zlib
+  ];
+
+  strictDeps = true;
+
+  NIX_LDFLAGS = lib.strings.concatStringsSep " " [
+    "-L${lib.getLib gtest}"
+    "-lgtest"
+  ];
+
+  cmakeFlags = [
+    "-DCMAKE_BUILD_TYPE=Release"
+    "-DSTATIC_BUILD=OFF"
+    "-DORTHANC_FRAMEWORK_SOURCE=system"
+  ];
+
+  meta = {
+    description = "Plugin that extends Orthanc with support for the DICOMweb protocols";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      drupol
+      dvcorreia
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
