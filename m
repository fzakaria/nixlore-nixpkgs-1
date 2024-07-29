From: "Filippo Berto" <berto.f@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] ndn-tools: move to by-name
Date: Mon, 29 Jul 2024 16:48:06 +0000
Message-ID: <330897.patch.4f5ccc4fe7d5@nixpkgs.nixlore.dev>
In-Reply-To: <330897@nixpkgs.nixlore.dev>
References: <330897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330897/commits/4f5ccc4fe7d555f1e6d2e222ab7185843add1377
X-GitHub-Login: bertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nd/ndn-tools/package.nix       | 56 +++++++++++++++++++++
 pkgs/tools/networking/ndn-tools/default.nix | 56 ---------------------
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 56 insertions(+), 58 deletions(-)
 create mode 100644 pkgs/by-name/nd/ndn-tools/package.nix
 delete mode 100644 pkgs/tools/networking/ndn-tools/default.nix

diff --git a/pkgs/by-name/nd/ndn-tools/package.nix b/pkgs/by-name/nd/ndn-tools/package.nix
new file mode 100644
index 000000000000..52941aa57fce
--- /dev/null
+++ b/pkgs/by-name/nd/ndn-tools/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  boost ? ndn-cxx.boost,
+  fetchFromGitHub,
+  libpcap,
+  ndn-cxx,
+  openssl,
+  pkg-config,
+  sphinx,
+  wafHook,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "ndn-tools";
+  version = "24.07";
+
+  src = fetchFromGitHub {
+    owner = "named-data";
+    repo = "ndn-tools";
+    rev = "ndn-tools-${version}";
+    sha256 = "sha256-rzGd+8SkztrkXRXcEcQm6rOtAGnF7h/Jg8jaBb7FP9w=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    sphinx
+    wafHook
+  ];
+  buildInputs = [
+    libpcap
+    ndn-cxx
+    openssl
+  ];
+
+  wafConfigureFlags = [
+    "--boost-includes=${boost.dev}/include"
+    "--boost-libs=${boost.out}/lib"
+    "--with-tests"
+  ];
+
+  doCheck = false; # some tests fail because of the sandbox environment
+  checkPhase = ''
+    runHook preCheck
+    build/unit-tests
+    runHook postCheck
+  '';
+
+  meta = with lib; {
+    homepage = "https://named-data.net/";
+    description = "Named Data Networking (NDN) Essential Tools";
+    license = licenses.gpl3Plus;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ bertof ];
+  };
+}
diff --git a/pkgs/tools/networking/ndn-tools/default.nix b/pkgs/tools/networking/ndn-tools/default.nix
deleted file mode 100644
index 52941aa57fce..000000000000
--- a/pkgs/tools/networking/ndn-tools/default.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  stdenv,
-  boost ? ndn-cxx.boost,
-  fetchFromGitHub,
-  libpcap,
-  ndn-cxx,
-  openssl,
-  pkg-config,
-  sphinx,
-  wafHook,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "ndn-tools";
-  version = "24.07";
-
-  src = fetchFromGitHub {
-    owner = "named-data";
-    repo = "ndn-tools";
-    rev = "ndn-tools-${version}";
-    sha256 = "sha256-rzGd+8SkztrkXRXcEcQm6rOtAGnF7h/Jg8jaBb7FP9w=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    sphinx
-    wafHook
-  ];
-  buildInputs = [
-    libpcap
-    ndn-cxx
-    openssl
-  ];
-
-  wafConfigureFlags = [
-    "--boost-includes=${boost.dev}/include"
-    "--boost-libs=${boost.out}/lib"
-    "--with-tests"
-  ];
-
-  doCheck = false; # some tests fail because of the sandbox environment
-  checkPhase = ''
-    runHook preCheck
-    build/unit-tests
-    runHook postCheck
-  '';
-
-  meta = with lib; {
-    homepage = "https://named-data.net/";
-    description = "Named Data Networking (NDN) Essential Tools";
-    license = licenses.gpl3Plus;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ bertof ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bb2bdbc212b8..dab216d9cd91 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19207,8 +19207,6 @@ with pkgs;
     cudaPackages = cudaPackages_11;
   };
 
-  ndn-tools = callPackage ../tools/networking/ndn-tools { };
-
   nfd = callPackage ../servers/nfd { };
 
   cddlib = callPackage ../development/libraries/cddlib { };
