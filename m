From: "Eric Yen" <eric@ericyen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] cleanup package
Date: Thu, 21 Mar 2024 04:53:08 +0000
Message-ID: <297619.patch.84d7bf64af5e@nixpkgs.nixlore.dev>
In-Reply-To: <297619@nixpkgs.nixlore.dev>
References: <297619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297619/commits/84d7bf64af5ee3d91b96e5eb6d766669ac82a7f1
X-GitHub-Login: EricTheMagician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linkwarden/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/linkwarden/package.nix b/pkgs/by-name/li/linkwarden/package.nix
index 3dfb3bcd4fc0..0291d58716c8 100644
--- a/pkgs/by-name/li/linkwarden/package.nix
+++ b/pkgs/by-name/li/linkwarden/package.nix
@@ -9,7 +9,6 @@
   nodejs,
   runCommand,
   yarn,
-  writeShellScript,
   writers,
 }:
 let
@@ -119,12 +118,12 @@ let
       {
         rootFolder = preStart.outPath;
         preStartScript = writers.writeBash "${pname}-${version}-preStart" ''
-          cd ${preStart.outPath}
+          cd ${preStart}
           ${commonEnvironment}
           ${yarn}/bin/yarn --offline run prisma migrate deploy
         '';
         startScript = writers.writeBash "${pname}-${version}-start" ''
-          cd ${preStart.outPath}
+          cd ${preStart}
           ${yarn}/bin/yarn start
 
         '';
