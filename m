From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] gnumake{,42}: remove code for macOS < 11
Date: Sat, 04 Jan 2025 22:54:04 +0000
Message-ID: <370999.patch.42522c0850be@nixpkgs.nixlore.dev>
In-Reply-To: <370999@nixpkgs.nixlore.dev>
References: <370999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370999/commits/42522c0850be7c5952e8fde23c7fd61503d92737
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnumake42/package.nix                | 12 +-----------
 .../tools/build-managers/gnumake/default.nix         | 12 +-----------
 2 files changed, 2 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/gn/gnumake42/package.nix b/pkgs/by-name/gn/gnumake42/package.nix
index dc323447af9b..2d7b0394a004 100644
--- a/pkgs/by-name/gn/gnumake42/package.nix
+++ b/pkgs/by-name/gn/gnumake42/package.nix
@@ -33,17 +33,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = lib.optionals guileSupport [ pkg-config ];
   buildInputs = lib.optionals guileSupport [ guile ];
 
-  configureFlags =
-    lib.optional guileSupport "--with-guile"
-
-    # Make uses this test to decide whether it should keep track of
-    # subseconds. Apple made this possible with APFS and macOS 10.13.
-    # However, we still support macOS 10.11 and 10.12. Binaries built
-    # in Nixpkgs will be unable to use futimens to set mtime less than
-    # a second. So, tell Make to ignore nanoseconds in mtime here by
-    # overriding the autoconf test for the struct.
-    # See https://github.com/NixOS/nixpkgs/issues/51221 for discussion.
-    ++ lib.optional stdenv.hostPlatform.isDarwin "ac_cv_struct_st_mtim_nsec=no";
+  configureFlags = lib.optional guileSupport "--with-guile";
 
   outputs = [
     "out"
diff --git a/pkgs/development/tools/build-managers/gnumake/default.nix b/pkgs/development/tools/build-managers/gnumake/default.nix
index e5fc56c2249b..81cfedf6f604 100644
--- a/pkgs/development/tools/build-managers/gnumake/default.nix
+++ b/pkgs/development/tools/build-managers/gnumake/default.nix
@@ -43,17 +43,7 @@ stdenv.mkDerivation rec {
   ];
   buildInputs = lib.optionals guileEnabled [ guile ];
 
-  configureFlags =
-    lib.optional guileEnabled "--with-guile"
-
-    # Make uses this test to decide whether it should keep track of
-    # subseconds. Apple made this possible with APFS and macOS 10.13.
-    # However, we still support macOS 10.11 and 10.12. Binaries built
-    # in Nixpkgs will be unable to use futimens to set mtime less than
-    # a second. So, tell Make to ignore nanoseconds in mtime here by
-    # overriding the autoconf test for the struct.
-    # See https://github.com/NixOS/nixpkgs/issues/51221 for discussion.
-    ++ lib.optional stdenv.hostPlatform.isDarwin "ac_cv_struct_st_mtim_nsec=no";
+  configureFlags = lib.optional guileEnabled "--with-guile";
 
   outputs = [
     "out"
