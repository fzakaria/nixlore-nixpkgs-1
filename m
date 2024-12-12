From: "renesat" <self@renesat.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rage: add mount feature
Date: Thu, 12 Dec 2024 21:46:22 +0000
Message-ID: <364725.patch.9411f51a06af@nixpkgs.nixlore.dev>
In-Reply-To: <364725@nixpkgs.nixlore.dev>
References: <364725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364725/commits/9411f51a06af673f0b243278a8f274a3f5fb77c8
X-GitHub-Login: renesat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rage/package.nix | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ra/rage/package.nix b/pkgs/by-name/ra/rage/package.nix
index d7853cda2f63..d5df99e5427c 100644
--- a/pkgs/by-name/ra/rage/package.nix
+++ b/pkgs/by-name/ra/rage/package.nix
@@ -4,6 +4,9 @@
   rustPlatform,
   fetchFromGitHub,
   installShellFiles,
+  pkg-config,
+  fuse,
+  fuse3,
   darwin,
 }:
 
@@ -20,13 +23,19 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-Nhm6xn7Upc9m+sTU9Pw3NGdpvwHvb4JGN6CQuMykILo=";
 
+  buildFeatures = lib.lists.optional stdenv.hostPlatform.isUnix "mount";
+
   nativeBuildInputs = [
     installShellFiles
-  ];
-
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-    darwin.apple_sdk.frameworks.Foundation
-  ];
+  ] ++ lib.lists.optional stdenv.hostPlatform.isUnix pkg-config;
+
+  buildInputs =
+    lib.optionals stdenv.hostPlatform.isUnix [
+      (if stdenv.hostPlatform.isDarwin then fuse else fuse3)
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      darwin.apple_sdk.frameworks.Foundation
+    ];
 
   # cargo test has an x86-only dependency
   doCheck = stdenv.hostPlatform.isx86;
