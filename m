From: "Ashish SHUKLA" <ashish.is@lostca.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gaucheBootstrap: unbreak on darwin platform
Date: Fri, 11 Oct 2024 18:41:14 +0000
Message-ID: <347967.patch.cb1c8db9aeb3@nixpkgs.nixlore.dev>
In-Reply-To: <347967@nixpkgs.nixlore.dev>
References: <347967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347967/commits/cb1c8db9aeb30f522c6fe5f84b10174ee452b421
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar to gauche, add a dependency on CoreServices for darwin platform.
---
 pkgs/development/interpreters/gauche/boot.nix | 3 ++-
 pkgs/top-level/all-packages.nix               | 4 +++-
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/gauche/boot.nix b/pkgs/development/interpreters/gauche/boot.nix
index 497ebba15557..cda635afd1d9 100644
--- a/pkgs/development/interpreters/gauche/boot.nix
+++ b/pkgs/development/interpreters/gauche/boot.nix
@@ -10,6 +10,7 @@
   zlib,
   mbedtls,
   cacert,
+  CoreServices,
 }:
 
 stdenv.mkDerivation rec {
@@ -35,7 +36,7 @@ stdenv.mkDerivation rec {
     zlib
     mbedtls
     cacert
-  ];
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ CoreServices ];
 
   postPatch = ''
     patchShebangs .
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 489fe0a38e1a..306adf4c2cb9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29202,7 +29202,9 @@ with pkgs;
     };
   };
 
-  gaucheBootstrap = darwin.apple_sdk_11_0.callPackage ../development/interpreters/gauche/boot.nix { };
+  gaucheBootstrap = darwin.apple_sdk_11_0.callPackage ../development/interpreters/gauche/boot.nix {
+    inherit (darwin.apple_sdk_11_0.frameworks) CoreServices;
+  };
 
   gauche = darwin.apple_sdk_11_0.callPackage ../development/interpreters/gauche {
     inherit (darwin.apple_sdk_11_0.frameworks) CoreServices;
