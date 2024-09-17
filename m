From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] asouldocs: add passthru.tests.version
Date: Tue, 17 Sep 2024 20:07:27 +0000
Message-ID: <342625.patch.53c7d6fd6b4c@nixpkgs.nixlore.dev>
In-Reply-To: <342625@nixpkgs.nixlore.dev>
References: <342625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342625/commits/53c7d6fd6b4cc6c44b9b1598953756a6cf0627b7
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asouldocs/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/as/asouldocs/package.nix b/pkgs/by-name/as/asouldocs/package.nix
index 28d65ce01f66..f5392796fdde 100644
--- a/pkgs/by-name/as/asouldocs/package.nix
+++ b/pkgs/by-name/as/asouldocs/package.nix
@@ -1,7 +1,9 @@
 {
   lib,
+  asouldocs,
   buildGoModule,
   fetchFromGitHub,
+  testers,
 }:
 
 buildGoModule rec {
@@ -17,6 +19,11 @@ buildGoModule rec {
 
   vendorHash = "sha256-T/KLiSK6bxXGkmVJ5aGrfHTUfLs/ElGyWSoCL5kb/KU=";
 
+  passthru.tests.version = testers.testVersion {
+    package = asouldocs;
+    command = "asouldocs --version";
+  };
+
   meta = with lib; {
     description = "Web server for multi-language, real-time synchronization and searchable documentation";
     homepage = "https://asouldocs.dev/";
