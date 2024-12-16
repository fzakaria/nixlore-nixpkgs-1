From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.pydantic-core: the maturin fix is no longer needed
Date: Mon, 16 Dec 2024 09:19:13 +0000
Message-ID: <365540.patch.9edda767f9c2@nixpkgs.nixlore.dev>
In-Reply-To: <365540@nixpkgs.nixlore.dev>
References: <365540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365540/commits/9edda767f9c23a261d9b6b80711d115d89931b61
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydantic-core/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/pydantic-core/default.nix b/pkgs/development/python-modules/pydantic-core/default.nix
index cefbc3baf9b4..9e71bbec8a87 100644
--- a/pkgs/development/python-modules/pydantic-core/default.nix
+++ b/pkgs/development/python-modules/pydantic-core/default.nix
@@ -13,7 +13,6 @@
   pytest-timeout,
   pytest-mock,
   dirty-equals,
-  python,
 }:
 
 let
@@ -37,9 +36,6 @@ let
       hash = "sha256-kY+XSiwfh1ao0vvqz1M23CONeh/T8uN8YpHf/GOphTk=";
     };
 
-    # Fixes cross compilation to aarch64-linux
-    maturinBuildFlags = [ "--interpreter ${python.executable}" ];
-
     nativeBuildInputs = [
       cargo
       rustPlatform.cargoSetupHook
