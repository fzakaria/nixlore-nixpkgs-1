From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] blobfuse: add update script
Date: Sat, 22 Mar 2025 06:11:11 +0000
Message-ID: <392019.patch.dc2a1d8f342b@nixpkgs.nixlore.dev>
In-Reply-To: <392019@nixpkgs.nixlore.dev>
References: <392019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392019/commits/dc2a1d8f342bcfeab06282d1741a979b807ea589
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blobfuse/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bl/blobfuse/package.nix b/pkgs/by-name/bl/blobfuse/package.nix
index 6ec9a31943f4..9372ee41de8e 100644
--- a/pkgs/by-name/bl/blobfuse/package.nix
+++ b/pkgs/by-name/bl/blobfuse/package.nix
@@ -5,6 +5,7 @@
   fuse3,
   testers,
   blobfuse,
+  nix-update-script,
 }:
 
 let
@@ -28,7 +29,10 @@ buildGoModule {
   # https://github.com/NixOS/nixpkgs/pull/201196/files#diff-e669dbe391f8856f4564f26023fe147a7b720aeefe6869ab7a218f02a8247302R20
   doCheck = false;
 
-  passthru.tests.version = testers.testVersion { package = blobfuse; };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion { package = blobfuse; };
+  };
 
   meta = with lib; {
     description = "Mount an Azure Blob storage as filesystem through FUSE";
