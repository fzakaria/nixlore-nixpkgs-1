From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] colorls: fix local gem ignored warning
Date: Wed, 25 Jun 2025 16:54:25 +0000
Message-ID: <419968.patch.343279ec23ac@nixpkgs.nixlore.dev>
In-Reply-To: <419968@nixpkgs.nixlore.dev>
References: <419968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419968/commits/343279ec23ac1f406618bb95d35608e304c2e5b0
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/colorls/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/colorls/package.nix b/pkgs/by-name/co/colorls/package.nix
index ff4677735bd2..ba8d8d9ea170 100644
--- a/pkgs/by-name/co/colorls/package.nix
+++ b/pkgs/by-name/co/colorls/package.nix
@@ -1,11 +1,11 @@
 {
   lib,
   bundlerApp,
-  ruby,
+  ruby_3_4,
   bundlerUpdateScript,
 }:
 
-bundlerApp {
+(bundlerApp.override { ruby = ruby_3_4; }) {
   pname = "colorls";
 
   gemdir = ./.;
@@ -22,7 +22,7 @@ bundlerApp {
       nicknovitski
       cbley
     ];
-    platforms = ruby.meta.platforms;
+    platforms = ruby_3_4.meta.platforms;
     mainProgram = "colorls";
   };
 }
