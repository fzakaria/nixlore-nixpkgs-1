From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] miniflux: remove `buildGoModule` pin, replace `let in` with `rec`
Date: Sun, 17 Dec 2023 18:54:41 +0000
Message-ID: <275044.patch.a681ff90b7ce@nixpkgs.nixlore.dev>
In-Reply-To: <275044@nixpkgs.nixlore.dev>
References: <275044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275044/commits/a681ff90b7cee38da2eebfb96dd9c48ee1807cc1
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both nixos-unstable and nixos-23.11 now default to go 1.21 for
buildGoModule, rendering the pin redundant.
---
 pkgs/servers/miniflux/default.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/servers/miniflux/default.nix b/pkgs/servers/miniflux/default.nix
index 0851b489ba80..21c754ed90a9 100644
--- a/pkgs/servers/miniflux/default.nix
+++ b/pkgs/servers/miniflux/default.nix
@@ -1,16 +1,13 @@
-{ lib, buildGo121Module, fetchFromGitHub, installShellFiles, nixosTests }:
+{ lib, buildGoModule, fetchFromGitHub, installShellFiles, nixosTests }:
 
-let
+buildGoModule rec {
   pname = "miniflux";
   version = "2.0.51";
 
-in buildGo121Module {
-  inherit pname version;
-
   src = fetchFromGitHub {
-    owner = pname;
+    owner = "miniflux";
     repo = "v2";
-    rev = version;
+    rev = "refs/tags/${version}";
     hash = "sha256-gffiZOsHUYTDEjIdKUPyKbsdRKX890aG6GY72LYESkA=";
   };
 
