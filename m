From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libunistring: fix sdk version
Date: Mon, 08 Jul 2024 11:42:31 +0000
Message-ID: <325520.patch.f2e5e8b1add7@nixpkgs.nixlore.dev>
In-Reply-To: <325520@nixpkgs.nixlore.dev>
References: <325520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325520/commits/f2e5e8b1add751e01b077e573963f6500bd9d9b4
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per the discussion at:
https://github.com/NixOS/nixpkgs/pull/291282#discussion_r1668442573
mixing SDK versions breaks building on x86_64-darwin

Co-authored-by: reckenrode <randy@largeandhighquality.com>
---
 pkgs/development/libraries/libunistring/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libunistring/default.nix b/pkgs/development/libraries/libunistring/default.nix
index 8876c3292f90..13ffffe6aa74 100644
--- a/pkgs/development/libraries/libunistring/default.nix
+++ b/pkgs/development/libraries/libunistring/default.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
   propagatedBuildInputs = lib.optional (!stdenv.isLinux) libiconv;
   buildInputs = lib.optionals stdenv.isDarwin [
-    darwin.apple_sdk_11_0.frameworks.CoreServices
+    darwin.apple_sdk.frameworks.CoreServices
   ];
   nativeBuildInputs = [ updateAutotoolsGnuConfigScriptsHook ];
 
