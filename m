From: "Mitchell Pleune" <mitchpleune@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib2geom: disable broken tests when gcc.arch is set
Date: Mon, 14 Apr 2025 14:45:39 +0000
Message-ID: <398581.patch.d8cf7fc16ed1@nixpkgs.nixlore.dev>
In-Reply-To: <398581@nixpkgs.nixlore.dev>
References: <398581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398581/commits/d8cf7fc16ed15c5fdbab214baee24ef89ea31cb4
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These tests seem to be flakey when not compiling for generic x86_64

https://gitlab.com/inkscape/lib2geom/-/issues/82
https://gitlab.com/inkscape/lib2geom/-/issues/63
https://gitlab.com/inkscape/lib2geom/-/issues/75
https://gitlab.com/inkscape/lib2geom/-/issues/69
and more
---
 pkgs/by-name/li/lib2geom/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/lib2geom/package.nix b/pkgs/by-name/li/lib2geom/package.nix
index 1168e7bc2384..b2d53256c543 100644
--- a/pkgs/by-name/li/lib2geom/package.nix
+++ b/pkgs/by-name/li/lib2geom/package.nix
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
           # https://gitlab.com/inkscape/lib2geom/-/issues/70
           "circle-test"
         ]
-        ++ lib.optionals (stdenv.hostPlatform.system != "x86_64-linux") [
+        ++ lib.optionals (stdenv.hostPlatform.system != "x86_64-linux" || stdenv.hostPlatform ? gcc.arch) [
           # Broken on all platforms, test just accidentally passes on some.
           # https://gitlab.com/inkscape/lib2geom/-/issues/63
           "elliptical-arc-test"
