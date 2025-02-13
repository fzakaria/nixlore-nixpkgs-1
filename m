From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ldid: move to pkgs/by-name
Date: Thu, 13 Feb 2025 13:20:31 +0000
Message-ID: <381751.patch.acd9639d8894@nixpkgs.nixlore.dev>
In-Reply-To: <381751@nixpkgs.nixlore.dev>
References: <381751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381751/commits/acd9639d88942b0d4b94d73135d5cd2f6ddb6666
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ld/ldid/package.nix        | 71 +++++++++++++++++++++++++
 pkgs/development/tools/ldid/default.nix | 71 -------------------------
 pkgs/top-level/all-packages.nix         |  2 +-
 3 files changed, 72 insertions(+), 72 deletions(-)
 create mode 100644 pkgs/by-name/ld/ldid/package.nix
 delete mode 100644 pkgs/development/tools/ldid/default.nix

diff --git a/pkgs/by-name/ld/ldid/package.nix b/pkgs/by-name/ld/ldid/package.nix
new file mode 100644
index 000000000000..c0c2645ab094
--- /dev/null
+++ b/pkgs/by-name/ld/ldid/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+  libplist,
+  libxml2,
+  openssl,
+  CoreFoundation,
+  Security,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "ldid";
+  version = "2.1.5";
+
+  src = fetchgit {
+    url = "git://git.saurik.com/ldid.git";
+    rev = "v${version}";
+    hash = "sha256-RM5pU3mrgyvwNfWKNvCT3UYVGKtVhD7ifgp8fq9xXiM=";
+  };
+
+  strictDeps = true;
+
+  buildInputs =
+    [
+      libplist
+      libxml2
+      openssl
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      CoreFoundation
+      Security
+    ];
+
+  NIX_LDFLAGS =
+    [
+      "-lcrypto"
+      "-lplist-2.0"
+      "-lxml2"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      "-framework CoreFoundation"
+      "-framework Security"
+    ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    cc -c -o lookup2.o lookup2.c -I.
+    c++ -std=c++11 -o ldid lookup2.o ldid.cpp -I. ${toString NIX_LDFLAGS}
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 {,$out/bin/}ldid
+    ln -s $out/bin/ldid $out/bin/ldid2
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Link Identity Editor";
+    homepage = "https://cydia.saurik.com/info/ldid/";
+    maintainers = with maintainers; [ wegank ];
+    platforms = platforms.unix;
+    license = licenses.agpl3Only;
+  };
+}
diff --git a/pkgs/development/tools/ldid/default.nix b/pkgs/development/tools/ldid/default.nix
deleted file mode 100644
index c0c2645ab094..000000000000
--- a/pkgs/development/tools/ldid/default.nix
+++ /dev/null
@@ -1,71 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchgit,
-  libplist,
-  libxml2,
-  openssl,
-  CoreFoundation,
-  Security,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "ldid";
-  version = "2.1.5";
-
-  src = fetchgit {
-    url = "git://git.saurik.com/ldid.git";
-    rev = "v${version}";
-    hash = "sha256-RM5pU3mrgyvwNfWKNvCT3UYVGKtVhD7ifgp8fq9xXiM=";
-  };
-
-  strictDeps = true;
-
-  buildInputs =
-    [
-      libplist
-      libxml2
-      openssl
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      CoreFoundation
-      Security
-    ];
-
-  NIX_LDFLAGS =
-    [
-      "-lcrypto"
-      "-lplist-2.0"
-      "-lxml2"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      "-framework CoreFoundation"
-      "-framework Security"
-    ];
-
-  buildPhase = ''
-    runHook preBuild
-
-    cc -c -o lookup2.o lookup2.c -I.
-    c++ -std=c++11 -o ldid lookup2.o ldid.cpp -I. ${toString NIX_LDFLAGS}
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm755 {,$out/bin/}ldid
-    ln -s $out/bin/ldid $out/bin/ldid2
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Link Identity Editor";
-    homepage = "https://cydia.saurik.com/info/ldid/";
-    maintainers = with maintainers; [ wegank ];
-    platforms = platforms.unix;
-    license = licenses.agpl3Only;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6cdb7c778357..1afbcacb55f0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18290,7 +18290,7 @@ with pkgs;
     wlroots = wlroots_0_17;
   };
 
-  ldid = callPackage ../development/tools/ldid {
+  ldid = callPackage ../by-name/ld/ldid/package.nix {
     inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
   };
 
