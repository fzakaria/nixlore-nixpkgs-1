From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] tandoor-recipes: fix nested python.pkgs use
Date: Mon, 31 Mar 2025 08:02:48 +0000
Message-ID: <394838.patch.fe0e29587f7c@nixpkgs.nixlore.dev>
In-Reply-To: <394838@nixpkgs.nixlore.dev>
References: <394838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394838/commits/fe0e29587f7c2525ceeba12560140123d2f8dd03
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tandoor-recipes/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/tandoor-recipes/package.nix b/pkgs/by-name/ta/tandoor-recipes/package.nix
index be9e72dd8a57..2691a568b607 100644
--- a/pkgs/by-name/ta/tandoor-recipes/package.nix
+++ b/pkgs/by-name/ta/tandoor-recipes/package.nix
@@ -9,7 +9,7 @@ let
 
   frontend = callPackage ./frontend.nix { };
 in
-python.pkgs.pythonPackages.buildPythonPackage {
+python.pkgs.buildPythonPackage {
   pname = "tandoor-recipes";
 
   inherit (common) version src;
