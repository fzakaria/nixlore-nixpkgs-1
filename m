From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] xwayland-satellite: use binary wrapper
Date: Mon, 14 Oct 2024 14:10:44 +0000
Message-ID: <348543.patch.c6dc80048dd6@nixpkgs.nixlore.dev>
In-Reply-To: <348543@nixpkgs.nixlore.dev>
References: <348543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348543/commits/c6dc80048dd660b145afb1eb8d351714841700e6
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't require the overhead of a shell wrapper here as we're only
manipulating $PATH
---
 pkgs/by-name/xw/xwayland-satellite/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xw/xwayland-satellite/package.nix b/pkgs/by-name/xw/xwayland-satellite/package.nix
index 7d4348c55295..19194ffabd85 100644
--- a/pkgs/by-name/xw/xwayland-satellite/package.nix
+++ b/pkgs/by-name/xw/xwayland-satellite/package.nix
@@ -2,7 +2,7 @@
   lib,
   fetchFromGitHub,
   libxcb,
-  makeWrapper,
+  makeBinaryWrapper,
   pkg-config,
   rustPlatform,
   unstableGitUpdater,
@@ -30,7 +30,7 @@ rustPlatform.buildRustPackage {
   cargoHash = "sha256-1EtwGMoLfYK0VZj8jdQiweO/RHGBzyEoeMEI4pmqfu8=";
 
   nativeBuildInputs = [
-    makeWrapper
+    makeBinaryWrapper
     pkg-config
     rustPlatform.bindgenHook
   ];
