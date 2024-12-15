From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pydantic-core: fix aarch64-linux cross compilation
Date: Sun, 15 Dec 2024 19:28:37 +0000
Message-ID: <365422.patch.aa788a5f1fc8@nixpkgs.nixlore.dev>
In-Reply-To: <365422@nixpkgs.nixlore.dev>
References: <365422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365422/commits/aa788a5f1fc898f7081135c63aa29bff930741bd
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydantic-core/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/pydantic-core/default.nix b/pkgs/development/python-modules/pydantic-core/default.nix
index 9e71bbec8a87..cefbc3baf9b4 100644
--- a/pkgs/development/python-modules/pydantic-core/default.nix
+++ b/pkgs/development/python-modules/pydantic-core/default.nix
@@ -13,6 +13,7 @@
   pytest-timeout,
   pytest-mock,
   dirty-equals,
+  python,
 }:
 
 let
@@ -36,6 +37,9 @@ let
       hash = "sha256-kY+XSiwfh1ao0vvqz1M23CONeh/T8uN8YpHf/GOphTk=";
     };
 
+    # Fixes cross compilation to aarch64-linux
+    maturinBuildFlags = [ "--interpreter ${python.executable}" ];
+
     nativeBuildInputs = [
       cargo
       rustPlatform.cargoSetupHook
