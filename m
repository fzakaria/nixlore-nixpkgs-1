From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] swiftpm: remove code for macOS < 11
Date: Fri, 03 Jan 2025 18:20:22 +0000
Message-ID: <370693.patch.6240f6c3e33c@nixpkgs.nixlore.dev>
In-Reply-To: <370693@nixpkgs.nixlore.dev>
References: <370693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370693/commits/6240f6c3e33c453e22c8c9497ba586bd5969a23c
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/swift/swiftpm/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/swift/swiftpm/default.nix b/pkgs/development/compilers/swift/swiftpm/default.nix
index 76b2ad2d7696..cb30fa8242c7 100644
--- a/pkgs/development/compilers/swift/swiftpm/default.nix
+++ b/pkgs/development/compilers/swift/swiftpm/default.nix
@@ -18,7 +18,6 @@
   makeWrapper,
   DarwinTools, # sw_vers
   cctools, # vtool
-  darwinMinVersionHook,
   xcbuild,
   CryptoKit,
   LocalAuthentication,
@@ -387,7 +386,7 @@ let
         swift-driver
         swift-system
         swift-tools-support-core
-      ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ (darwinMinVersionHook "10.15.4") ];
+      ];
 
       cmakeFlags = [
         "-DUSE_CMAKE_INSTALL=ON"
@@ -422,8 +421,7 @@ stdenv.mkDerivation (
       ++ lib.optionals stdenv.hostPlatform.isDarwin [
         CryptoKit
         LocalAuthentication
-      ]
-      ++ lib.optionals stdenv.hostPlatform.isDarwin [ (darwinMinVersionHook "10.15.4") ];
+      ];
 
     configurePhase =
       generated.configure
