From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/25] nexttrace: unpin Go builder, mark broken on darwin
Date: Fri, 28 Mar 2025 14:36:35 +0000
Message-ID: <394017.patch.c5194f644153@nixpkgs.nixlore.dev>
In-Reply-To: <394017@nixpkgs.nixlore.dev>
References: <394017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394017/commits/c5194f644153b796a5e2bdc54ba3165d83f3794c
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like upsteam support for Go 1.23 was added in https://github.com/nxtrace/NTrace-core/commit/69588b0d14187ee00f48aa04e5617256148c3ecf,
project builds and run the help command.

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/ne/nexttrace/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nexttrace/package.nix b/pkgs/by-name/ne/nexttrace/package.nix
index 42535a4edb19..ca14a95e5dce 100644
--- a/pkgs/by-name/ne/nexttrace/package.nix
+++ b/pkgs/by-name/ne/nexttrace/package.nix
@@ -1,10 +1,11 @@
 {
   lib,
-  buildGo122Module,
+  buildGoModule,
   fetchFromGitHub,
+  stdenv,
 }:
 
-buildGo122Module rec {
+buildGoModule rec {
   pname = "nexttrace";
   version = "1.3.5";
 
@@ -34,5 +35,8 @@ buildGo122Module rec {
     license = licenses.gpl3Only;
     maintainers = with maintainers; [ sharzy ];
     mainProgram = "nexttrace";
+    # Broken on darwin for Go toolchain > 1.22, with error:
+    # 'link: github.com/nxtrace/NTrace-core/trace/internal: invalid reference to net.internetSocket'
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
