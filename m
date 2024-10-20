From: "Samuel Tardieu" <sam@rfc1149.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] synfigstudio: enable parallel building for the `synfig` derivation
Date: Sun, 20 Oct 2024 12:13:01 +0000
Message-ID: <350009.patch.52e02e3f9f89@nixpkgs.nixlore.dev>
In-Reply-To: <350009@nixpkgs.nixlore.dev>
References: <350009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350009/commits/52e02e3f9f891497f192aeeacdd7753f6a486872
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was enabled for `synfigstudio`, but not for `synfig`, leading to
long build times.
---
 pkgs/applications/graphics/synfigstudio/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/graphics/synfigstudio/default.nix b/pkgs/applications/graphics/synfigstudio/default.nix
index e19da3fa15fe..128d10295e5f 100644
--- a/pkgs/applications/graphics/synfigstudio/default.nix
+++ b/pkgs/applications/graphics/synfigstudio/default.nix
@@ -78,6 +78,8 @@ let
       "CXXFLAGS=-std=c++14"
     ];
 
+    enableParallelBuilding = true;
+
     nativeBuildInputs = [
       pkg-config
       autoreconfHook
