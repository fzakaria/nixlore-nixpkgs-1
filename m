From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.google-drive-ocamlfuse: fix checks
Date: Fri, 23 May 2025 22:13:26 +0000
Message-ID: <410327.patch.e83524893a83@nixpkgs.nixlore.dev>
In-Reply-To: <410327@nixpkgs.nixlore.dev>
References: <410327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410327/commits/e83524893a835ce093c0e591f42c3fa122e8ac6e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9c90ae9f23d14e0ece9f614e3045dcc9ad941288)
---
 pkgs/applications/networking/google-drive-ocamlfuse/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/google-drive-ocamlfuse/default.nix b/pkgs/applications/networking/google-drive-ocamlfuse/default.nix
index 48af19cc590f..48d683e14f21 100644
--- a/pkgs/applications/networking/google-drive-ocamlfuse/default.nix
+++ b/pkgs/applications/networking/google-drive-ocamlfuse/default.nix
@@ -22,7 +22,7 @@ buildDunePackage rec {
     hash = "sha256-AWr1tcium70rXFKMTv6xcWxndOJua3UXG8Q04TN1Siw=";
   };
 
-  doCheck = lib.versionOlder ocaml.version "5.0";
+  doCheck = lib.versionAtLeast ocaml.version "5";
   checkInputs = [ ounit2 ];
 
   buildInputs = [
