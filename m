From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] galene: add updateScript
Date: Mon, 07 Jul 2025 07:06:36 +0000
Message-ID: <423121.patch.e20c5de7247c@nixpkgs.nixlore.dev>
In-Reply-To: <423121@nixpkgs.nixlore.dev>
References: <423121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423121/commits/e20c5de7247c4fd9b0fa50a1a6e60aa6618d4ef6
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/galene/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ga/galene/package.nix b/pkgs/by-name/ga/galene/package.nix
index a593b4e2f588..74beb7f8966e 100644
--- a/pkgs/by-name/ga/galene/package.nix
+++ b/pkgs/by-name/ga/galene/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   buildGoModule,
   nixosTests,
+  nix-update-script,
 }:
 
 buildGoModule rec {
@@ -36,6 +37,9 @@ buildGoModule rec {
 
   passthru = {
     tests.vm = nixosTests.galene.basic;
+    updateScript = nix-update-script {
+      extraArgs = [ "--version-regex=galene-(.*)" ];
+    };
   };
 
   meta = {
