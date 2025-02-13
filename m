From: "Brian McGillion" <bmg.avoin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] optinix: 0.1.3 -> 0.1.4
Date: Thu, 13 Feb 2025 03:56:38 +0000
Message-ID: <381645.patch.90537073b5ba@nixpkgs.nixlore.dev>
In-Reply-To: <381645@nixpkgs.nixlore.dev>
References: <381645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381645/commits/90537073b5ba8470b41b65def59afb37d081f2e9
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to version 0.1.4.

included changelog

https://gitlab.com/hmajid2301/optinix/-/releases/v0.1.4

Signed-off-by: Brian McGillion <bmg.avoin@gmail.com>
---
 pkgs/by-name/op/optinix/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/optinix/package.nix b/pkgs/by-name/op/optinix/package.nix
index d45a5ef7790e..1f0e0466b5f9 100644
--- a/pkgs/by-name/op/optinix/package.nix
+++ b/pkgs/by-name/op/optinix/package.nix
@@ -6,19 +6,24 @@
 }:
 buildGoModule rec {
   pname = "optinix";
-  version = "0.1.3";
+  version = "0.1.4";
 
   src = fetchFromGitLab {
     owner = "hmajid2301";
     repo = "optinix";
     rev = "v${version}";
-    hash = "sha256-Y+TCMKLLBcpGgbQbwt/F9PhcDoG9B156hHM9teD+vFA=";
+    hash = "sha256-OuzLTygfJj1ILT0lAcBC28vU5YLuq0ErZHsLHoQNWBA=";
   };
 
-  vendorHash = "sha256-kwAmp3pP2oEETztJ28fW1H6cMp0mCBiunVy41I8aeEk=";
+  vendorHash = "sha256-gnxG4VqdZbGQyXc1dl3pU7yr3BbZPH17OLAB3dffcrk=";
 
   nativeBuildInputs = [ installShellFiles ];
 
+  preBuild = ''
+    substituteInPlace vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go \
+      --replace-fail '!os.IsNotExist(err)' '!os.IsNotExist(err) && !os.IsPermission(err)'
+  '';
+
   postInstall = ''
     installShellCompletion --cmd optinix \
       --bash <($out/bin/optinix completion bash) \
@@ -31,6 +36,7 @@ buildGoModule rec {
     homepage = "https://gitlab.com/hmajid2301/optinix";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ hmajid2301 ];
+    changelog = "https://gitlab.com/hmajid2301/optinix/-/releases/v${version}";
     mainProgram = "optinix";
   };
 }
