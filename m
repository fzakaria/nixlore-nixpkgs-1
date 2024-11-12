From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "rav1e: use new Darwin SDK pattern"
Date: Tue, 12 Nov 2024 15:22:50 +0000
Message-ID: <355456.patch.0b700c72b77c@nixpkgs.nixlore.dev>
In-Reply-To: <355456@nixpkgs.nixlore.dev>
References: <355456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355456/commits/0b700c72b77c2dda8ae62b03ad6a9962f4f2d5aa
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Too many rebuilds.

This reverts commit c4a4f958cb5af702f61f88d0e762af1700c6a705.
---
 pkgs/by-name/ra/rav1e/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ra/rav1e/package.nix b/pkgs/by-name/ra/rav1e/package.nix
index 523b8e1de6a0..34dda9e57e3e 100644
--- a/pkgs/by-name/ra/rav1e/package.nix
+++ b/pkgs/by-name/ra/rav1e/package.nix
@@ -5,6 +5,8 @@
   rustPlatform,
   fetchCrate,
   cargo-c,
+  darwin,
+  libiconv,
   nasm,
   nix-update-script,
   testers,
@@ -27,6 +29,11 @@ rustPlatform.buildRustPackage rec {
     nasm
   ];
 
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    libiconv
+    darwin.apple_sdk.frameworks.Security
+  ];
+
   postPatch =
     ''
       # remove feature that requires libgit2 and is only used to print a version string
