From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] act: add passthru.tests.version
Date: Sat, 16 Nov 2024 05:47:28 +0000
Message-ID: <356374.patch.500c708ba6c7@nixpkgs.nixlore.dev>
In-Reply-To: <356374@nixpkgs.nixlore.dev>
References: <356374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356374/commits/500c708ba6c745cc3929f44f4fc82c92aad5b44d
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/act/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ac/act/package.nix b/pkgs/by-name/ac/act/package.nix
index b81967bec147..9e26c99508b8 100644
--- a/pkgs/by-name/ac/act/package.nix
+++ b/pkgs/by-name/ac/act/package.nix
@@ -2,6 +2,8 @@
   lib,
   fetchFromGitHub,
   buildGoModule,
+  testers,
+  act,
 }:
 
 let
@@ -28,6 +30,10 @@ buildGoModule {
     "-X main.version=${version}"
   ];
 
+  passthru.tests.version = testers.testVersion {
+    package = act;
+  };
+
   meta = {
     description = "Run your GitHub Actions locally";
     mainProgram = "act";
