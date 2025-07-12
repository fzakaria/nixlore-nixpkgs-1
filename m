From: "Ingo Reitz" <9l@9lo.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosmic-applets: backport upstream bugfix
Date: Sat, 12 Jul 2025 14:01:55 +0000
Message-ID: <424604.patch.e7e4299e2bee@nixpkgs.nixlore.dev>
In-Reply-To: <424604@nixpkgs.nixlore.dev>
References: <424604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424604/commits/e7e4299e2bee0a01c23d38ff1e85a79c1107b1ac
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes high CPU usage and by extension battery drain
---
 pkgs/by-name/co/cosmic-applets/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/co/cosmic-applets/package.nix b/pkgs/by-name/co/cosmic-applets/package.nix
index 415f168dd5b4..ebcf0db9586e 100644
--- a/pkgs/by-name/co/cosmic-applets/package.nix
+++ b/pkgs/by-name/co/cosmic-applets/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   rustPlatform,
   libcosmicAppHook,
   just,
@@ -32,6 +33,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
   useFetchCargoVendor = true;
   cargoHash = "sha256-wWs3B5hh2DP93i+4gGDTi+7NT4bj8ULJ+fT95sXxUdg=";
 
+  patches = [
+    (fetchpatch2 {
+      name = "fix-bluetooth-dbus-spam.patch";
+      url = "https://github.com/pop-os/cosmic-applets/commit/b6bb982f2dace0a3d19c78b4b4247760a8010d5b.patch?full_index=1";
+      hash = "sha256-S5F9rqYrB38T9R6i/n/j3s79Xeh6BMmNkC+E2kTsus4=";
+    })
+  ];
+
   nativeBuildInputs = [
     just
     pkg-config
