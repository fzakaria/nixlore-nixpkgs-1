From: "Benjamin Manuel" <ben@benmanuel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jfrog-cli: 2.56.1 -> 2.70.0, update go version
Date: Thu, 10 Oct 2024 14:30:12 +0000
Message-ID: <347746.patch.34254e38eaf8@nixpkgs.nixlore.dev>
In-Reply-To: <347746@nixpkgs.nixlore.dev>
References: <347746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347746/commits/34254e38eaf8deef928a5c614a8bfd7a79e0c0c1
X-GitHub-Login: bmanuel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/jfrog-cli/default.nix | 25 +++++--------------------
 1 file changed, 5 insertions(+), 20 deletions(-)

diff --git a/pkgs/tools/misc/jfrog-cli/default.nix b/pkgs/tools/misc/jfrog-cli/default.nix
index ac6696bbb7fe..39a3e0ad8582 100644
--- a/pkgs/tools/misc/jfrog-cli/default.nix
+++ b/pkgs/tools/misc/jfrog-cli/default.nix
@@ -1,37 +1,22 @@
 { lib
-, buildGoModule
+, buildGo123Module
 , fetchFromGitHub
 , nodejs
 , nix-update-script
 }:
 
-buildGoModule rec {
+buildGo123Module rec {
   pname = "jfrog-cli";
-  version = "2.56.1";
+  version = "2.70.0";
 
   src = fetchFromGitHub {
     owner = "jfrog";
     repo = "jfrog-cli";
     rev = "refs/tags/v${version}";
-    hash = "sha256-oUICnpVHRNCauWEplz7xH6AdP6CbbYX/Uy/QUPjwGHc=";
+    hash = "sha256-ddwGmXb616kDNNNTNUykiEWX/2ihUpgetZ/va943RiQ=";
   };
 
-  vendorHash = "sha256-zQjOOUlqL0Mj2DKHiG9rOfu41SKMO7C99JBJDycXAs4=";
-
-  # Upgrade the Go version during the vendoring FOD build because it fails otherwise.
-  overrideModAttrs = _: {
-    preBuild = ''
-      substituteInPlace go.mod --replace-fail 'go 1.20' 'go 1.21'
-    '';
-    postInstall = ''
-      cp go.mod "$out/go.mod"
-    '';
-  };
-
-  # Copy the modified go.mod we got from the vendoring process.
-  preBuild = ''
-    cp vendor/go.mod go.mod
-  '';
+  vendorHash = "sha256-CT+flwvPC9IRWBMyCHtj25F/szeeno9OHMs3+D0J58g=";
 
   postPatch = ''
     # Patch out broken test cleanup.
