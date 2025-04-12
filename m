From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mvfst: disable pacret & trivialautovarinit hardening flags
Date: Sat, 12 Apr 2025 21:36:22 +0000
Message-ID: <398219.patch.f2fb71233784@nixpkgs.nixlore.dev>
In-Reply-To: <398219@nixpkgs.nixlore.dev>
References: <398219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398219/commits/f2fb7123378456ffc87191bf40e26aa99a6efaa6
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mv/mvfst/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/mv/mvfst/package.nix b/pkgs/by-name/mv/mvfst/package.nix
index edc2a6808b6f..e258bbe65611 100644
--- a/pkgs/by-name/mv/mvfst/package.nix
+++ b/pkgs/by-name/mv/mvfst/package.nix
@@ -60,6 +60,13 @@ stdenv.mkDerivation (finalAttrs: {
     gtest
   ];
 
+  hardeningDisable = [
+    # causes test failures on aarch64
+    "pacret"
+    # causes empty cmake files to be generated
+    "trivialautovarinit"
+  ];
+
   cmakeFlags =
     [
       (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
