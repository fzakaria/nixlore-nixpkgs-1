From: "Jonathan Dickinson" <id@jonathan.dickinson.id>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rio: 0.1.17 -> 0.2.2
Date: Wed, 18 Dec 2024 20:52:44 +0000
Message-ID: <366328.patch.3d49d31dd6ed@nixpkgs.nixlore.dev>
In-Reply-To: <366328@nixpkgs.nixlore.dev>
References: <366328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366328/commits/3d49d31dd6edfb1ce6322bb22e198104fcc0a968
X-GitHub-Login: jcdickinson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rio/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ri/rio/package.nix b/pkgs/by-name/ri/rio/package.nix
index 7c6a6094b12b..d45c7867bdc3 100644
--- a/pkgs/by-name/ri/rio/package.nix
+++ b/pkgs/by-name/ri/rio/package.nix
@@ -54,16 +54,16 @@ let
 in
 rustPlatform.buildRustPackage rec {
   pname = "rio";
-  version = "0.1.17";
+  version = "0.2.2";
 
   src = fetchFromGitHub {
     owner = "raphamorim";
     repo = "rio";
     rev = "v${version}";
-    hash = "sha256-10E7tIuix0BGKFbADLhcReRC01FXV/dBivJjfSe/X/c=";
+    hash = "sha256-APKUjVJQ4rk+6etNNpI+/zYLIUrFPT7rqTjTBv0UH1w=";
   };
 
-  cargoHash = "sha256-yGOvY5+ThSey/k8ilTTC0CzaOIJtc4hDYmdrHJC3HyE=";
+  cargoHash = "sha256-ZZbqPT7vuK9pnXB2Ogy9LH2XLhJR7owSR55eK0baU7M=";
 
   nativeBuildInputs =
     [
@@ -95,6 +95,8 @@ rustPlatform.buildRustPackage rec {
   checkFlags = [
     # Fail to run in sandbox environment.
     "--skip=sys::unix::eventedfd::EventedFd"
+    # Presumably failing due to the lack of a real window manager/context.
+    "--skip=context::grid::test::"
   ];
 
   postInstall =
