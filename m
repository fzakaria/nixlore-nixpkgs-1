From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] godot: sync pname to top-level package name
Date: Sat, 10 May 2025 13:24:33 +0000
Message-ID: <405891.patch.37fe92d59515@nixpkgs.nixlore.dev>
In-Reply-To: <405891@nixpkgs.nixlore.dev>
References: <405891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405891/commits/37fe92d5951550b7404cf519ba5d6feff8c2d1e4
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts #300712
---
 pkgs/development/tools/godot/common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/godot/common.nix b/pkgs/development/tools/godot/common.nix
index bab845d6af5d..0054683b6f4f 100644
--- a/pkgs/development/tools/godot/common.nix
+++ b/pkgs/development/tools/godot/common.nix
@@ -66,7 +66,7 @@ let
   dotnet-sdk = dotnetCorePackages.sdk_8_0-source;
 
   attrs = finalAttrs: rec {
-    pname = "godot4${suffix}";
+    pname = "godot${suffix}";
     inherit version;
 
     src = fetchFromGitHub {
