From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.rpds-py: the maturin fix is no longer needed
Date: Mon, 16 Dec 2024 09:19:12 +0000
Message-ID: <365540.patch.c22422494616@nixpkgs.nixlore.dev>
In-Reply-To: <365540@nixpkgs.nixlore.dev>
References: <365540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365540/commits/c2242249461634f3008f1a9a65cb8abbc352f743
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rpds-py/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/rpds-py/default.nix b/pkgs/development/python-modules/rpds-py/default.nix
index 9498f3037da2..de6c7a29141f 100644
--- a/pkgs/development/python-modules/rpds-py/default.nix
+++ b/pkgs/development/python-modules/rpds-py/default.nix
@@ -9,7 +9,6 @@
   rustc,
   rustPlatform,
   libiconv,
-  python,
 }:
 
 buildPythonPackage rec {
@@ -31,8 +30,6 @@ buildPythonPackage rec {
     hash = "sha256-5vbR2EbrAPJ8pb78tj/+r9nOWgQDT5aO/LUQI4kAGjU=";
   };
 
-  maturinBuildFlags = [ "--interpreter ${python.executable}" ];
-
   nativeBuildInputs = [
     rustPlatform.cargoSetupHook
     rustPlatform.maturinBuildHook
