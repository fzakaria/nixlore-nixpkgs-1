From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] Format
Date: Mon, 31 Mar 2025 16:57:14 +0000
Message-ID: <394957.patch.a4f7e161b380@nixpkgs.nixlore.dev>
In-Reply-To: <394957@nixpkgs.nixlore.dev>
References: <394957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394957/commits/a4f7e161b380b35b2f7bc432659a95fd71254ad8
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modular/src/libfetchers-tests/package.nix | 18 ++++++++-------
 .../nix/modular/src/libutil/package.nix       | 22 ++++++++++---------
 2 files changed, 22 insertions(+), 18 deletions(-)

diff --git a/pkgs/tools/package-management/nix/modular/src/libfetchers-tests/package.nix b/pkgs/tools/package-management/nix/modular/src/libfetchers-tests/package.nix
index ae5b4e4d87d0..f6659130152e 100644
--- a/pkgs/tools/package-management/nix/modular/src/libfetchers-tests/package.nix
+++ b/pkgs/tools/package-management/nix/modular/src/libfetchers-tests/package.nix
@@ -38,14 +38,16 @@ mkMesonExecutable (finalAttrs: {
     (fileset.fileFilter (file: file.hasExt "hh") ./.)
   ];
 
-  buildInputs = [
-    nix-fetchers
-    nix-store-test-support
-    rapidcheck
-    gtest
-  ] ++ lib.optionals (lib.versionAtLeast version "2.27") [
-    libgit2
-  ];
+  buildInputs =
+    [
+      nix-fetchers
+      nix-store-test-support
+      rapidcheck
+      gtest
+    ]
+    ++ lib.optionals (lib.versionAtLeast version "2.27") [
+      libgit2
+    ];
 
   mesonFlags = [
   ];
diff --git a/pkgs/tools/package-management/nix/modular/src/libutil/package.nix b/pkgs/tools/package-management/nix/modular/src/libutil/package.nix
index d9b56a7d1ceb..e389fd59439c 100644
--- a/pkgs/tools/package-management/nix/modular/src/libutil/package.nix
+++ b/pkgs/tools/package-management/nix/modular/src/libutil/package.nix
@@ -41,16 +41,18 @@ mkMesonLibrary (finalAttrs: {
     (fileset.fileFilter (file: file.hasExt "hh") ./.)
   ];
 
-  buildInputs = [
-    brotli
-  ]
-  ++ lib.optional (lib.versionAtLeast version "2.27") [
-    libblake3
-  ]
-  ++ [
-    libsodium
-    openssl
-  ] ++ lib.optional stdenv.hostPlatform.isx86_64 libcpuid;
+  buildInputs =
+    [
+      brotli
+    ]
+    ++ lib.optional (lib.versionAtLeast version "2.27") [
+      libblake3
+    ]
+    ++ [
+      libsodium
+      openssl
+    ]
+    ++ lib.optional stdenv.hostPlatform.isx86_64 libcpuid;
 
   propagatedBuildInputs = [
     boost
