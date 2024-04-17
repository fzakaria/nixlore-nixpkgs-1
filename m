From: "Marco Burro" <marcoburro98@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] trak: use dependencies attr
Date: Wed, 17 Apr 2024 22:00:37 +0000
Message-ID: <304910.patch.18c0dc279259@nixpkgs.nixlore.dev>
In-Reply-To: <304910@nixpkgs.nixlore.dev>
References: <304910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304910/commits/18c0dc279259716faeceac14eeb08b9c772f6c8d
X-GitHub-Login: buurro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trak/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tr/trak/package.nix b/pkgs/by-name/tr/trak/package.nix
index e7539a6072fe..2129850159bd 100644
--- a/pkgs/by-name/tr/trak/package.nix
+++ b/pkgs/by-name/tr/trak/package.nix
@@ -17,7 +17,7 @@ python3Packages.buildPythonApplication rec {
 
   sourceRoot = "${src.name}/cli";
 
-  propagatedBuildInputs = with python3Packages; [
+  dependencies = with python3Packages; [
     questionary
     typer
   ] ++ typer.optional-dependencies.all;
