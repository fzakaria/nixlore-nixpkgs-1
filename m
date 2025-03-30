From: "qvalentin" <valentin.theodor@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/18] spliit: 1.19.0-pre -> 1.19.0
Date: Sun, 30 Mar 2025 14:08:31 +0000
Message-ID: <394621.patch.04f99b7bed6a@nixpkgs.nixlore.dev>
In-Reply-To: <394621@nixpkgs.nixlore.dev>
References: <394621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394621/commits/04f99b7bed6aa6d4e88a6ebba2083961d205a2c5
X-GitHub-Login: qvalentin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spliit/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sp/spliit/package.nix b/pkgs/by-name/sp/spliit/package.nix
index 51886b2d9804..20cc9b425f5d 100644
--- a/pkgs/by-name/sp/spliit/package.nix
+++ b/pkgs/by-name/sp/spliit/package.nix
@@ -8,22 +8,22 @@
   nixosTests,
 }:
 
-buildNpmPackage {
+buildNpmPackage rec {
   pname = "spliit";
-  version = "1.19.0-pre";
+  version = "1.19.0";
 
   src = fetchFromGitHub {
     owner = "spliit-app";
     repo = "spliit";
-    rev = "fca040a44db2990adc67c039ef5d103328c9bd64";
-    hash = "sha256-aTl2j4p1p7IQZyaWFxxkAmVjHIDU07FDzKJ7A/t/ZtU=";
+    tag = version;
+    hash = "sha256-lIfP3Ybos0j6bTS4rDLSK/QeTUR3IRJxCeMaCjzu9l8=";
   };
 
   preBuild = ''
     prisma generate
   '';
 
-  npmDepsHash = "sha256-YxR3wQ5LDsmiVJgrX4KzeFXJuJBh9/w69UVYEeswTe0=";
+  npmDepsHash = "sha256-RbUC92Ik0T9Tfe103srPkmZ5Ji5gNAmfxmkAB1WnL90=";
 
   buildInputs = [
     openssl
