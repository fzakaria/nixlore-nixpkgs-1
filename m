From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tippecanoe: migrate to by-name
Date: Tue, 27 Feb 2024 13:18:53 +0000
Message-ID: <291833.patch.2148188a55c3@nixpkgs.nixlore.dev>
In-Reply-To: <291833@nixpkgs.nixlore.dev>
References: <291833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291833/commits/2148188a55c396afbe3fbc58f776be7640b84688
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/tippecanoe/default.nix | 36 -------------------
 pkgs/by-name/ti/tippecanoe/package.nix        | 36 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 36 insertions(+), 38 deletions(-)
 delete mode 100644 pkgs/applications/misc/tippecanoe/default.nix
 create mode 100644 pkgs/by-name/ti/tippecanoe/package.nix

diff --git a/pkgs/applications/misc/tippecanoe/default.nix b/pkgs/applications/misc/tippecanoe/default.nix
deleted file mode 100644
index 3a949234c65a..000000000000
--- a/pkgs/applications/misc/tippecanoe/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, sqlite, zlib, perl, testers }:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "tippecanoe";
-  version = "2.46.0";
-
-  src = fetchFromGitHub {
-    owner = "felt";
-    repo = "tippecanoe";
-    rev = finalAttrs.version;
-    hash = "sha256-UsQb90DKK05JByF3rh6kcvSaugEemU2Gg4c/owImNVs=";
-  };
-
-  buildInputs = [ sqlite zlib ];
-  nativeCheckInputs = [ perl ];
-
-  makeFlags = [ "PREFIX=$(out)" ];
-
-  enableParallelBuilding = true;
-
-  # https://github.com/felt/tippecanoe/issues/148
-  doCheck = false;
-
-  passthru.tests.version = testers.testVersion {
-    package = finalAttrs.finalPackage;
-    version = "v${finalAttrs.version}";
-  };
-
-  meta = with lib; {
-    description = "Build vector tilesets from large collections of GeoJSON features";
-    homepage = "https://github.com/felt/tippecanoe";
-    license = licenses.bsd2;
-    maintainers = with maintainers; [ sikmir ];
-    platforms = platforms.unix;
-  };
-})
diff --git a/pkgs/by-name/ti/tippecanoe/package.nix b/pkgs/by-name/ti/tippecanoe/package.nix
new file mode 100644
index 000000000000..3a949234c65a
--- /dev/null
+++ b/pkgs/by-name/ti/tippecanoe/package.nix
@@ -0,0 +1,36 @@
+{ lib, stdenv, fetchFromGitHub, sqlite, zlib, perl, testers }:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tippecanoe";
+  version = "2.46.0";
+
+  src = fetchFromGitHub {
+    owner = "felt";
+    repo = "tippecanoe";
+    rev = finalAttrs.version;
+    hash = "sha256-UsQb90DKK05JByF3rh6kcvSaugEemU2Gg4c/owImNVs=";
+  };
+
+  buildInputs = [ sqlite zlib ];
+  nativeCheckInputs = [ perl ];
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  enableParallelBuilding = true;
+
+  # https://github.com/felt/tippecanoe/issues/148
+  doCheck = false;
+
+  passthru.tests.version = testers.testVersion {
+    package = finalAttrs.finalPackage;
+    version = "v${finalAttrs.version}";
+  };
+
+  meta = with lib; {
+    description = "Build vector tilesets from large collections of GeoJSON features";
+    homepage = "https://github.com/felt/tippecanoe";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ sikmir ];
+    platforms = platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2be05afa016b..03549fb2a98b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35568,8 +35568,6 @@ with pkgs;
     inherit (linuxPackages) x86_energy_perf_policy;
   };
 
-  tippecanoe = callPackage ../applications/misc/tippecanoe { };
-
   tmatrix = callPackage ../applications/misc/tmatrix { };
 
   tnef = callPackage ../applications/misc/tnef { };
