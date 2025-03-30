From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.tokenizers: the maturin fix is no longer needed
Date: Sun, 30 Mar 2025 23:29:00 +0000
Message-ID: <394748.patch.7eae05beb150@nixpkgs.nixlore.dev>
In-Reply-To: <394748@nixpkgs.nixlore.dev>
References: <394748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394748/commits/7eae05beb1506e057dfab8047dfb9adbe7e69540
X-GitHub-Login: notalltim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tokenizers/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/tokenizers/default.nix b/pkgs/development/python-modules/tokenizers/default.nix
index 99c4c2dc7e9e..fa604eea7ed7 100644
--- a/pkgs/development/python-modules/tokenizers/default.nix
+++ b/pkgs/development/python-modules/tokenizers/default.nix
@@ -5,7 +5,6 @@
   fetchurl,
   buildPythonPackage,
   fetchFromGitHub,
-  python,
 
   # nativeBuildInputs
   pkg-config,
@@ -95,7 +94,6 @@ buildPythonPackage rec {
   };
 
   sourceRoot = "${src.name}/bindings/python";
-  maturinBuildFlags = [ "--interpreter ${python.executable}" ];
 
   nativeBuildInputs = [
     pkg-config
