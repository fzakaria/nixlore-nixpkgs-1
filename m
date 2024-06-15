From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] garnet: don't use broken recursion scheme
Date: Sat, 15 Jun 2024 00:39:46 +0000
Message-ID: <319943.patch.7f1b82fb32b8@nixpkgs.nixlore.dev>
In-Reply-To: <319943@nixpkgs.nixlore.dev>
References: <319943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319943/commits/7f1b82fb32b8dc11d93bbea9004e7b876101ce1a
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/312345
---
 pkgs/by-name/ga/garnet/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ga/garnet/package.nix b/pkgs/by-name/ga/garnet/package.nix
index 0e58d4dea508..5e9aee917c4e 100644
--- a/pkgs/by-name/ga/garnet/package.nix
+++ b/pkgs/by-name/ga/garnet/package.nix
@@ -2,17 +2,16 @@
   lib,
   buildDotnetModule,
   fetchFromGitHub,
-  garnet,
   dotnetCorePackages,
 }:
-buildDotnetModule {
+buildDotnetModule rec {
   pname = "garnet";
   version = "1.0.13";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "garnet";
-    rev = "v${garnet.version}";
+    rev = "v${version}";
     hash = "sha256-mAZBYVOAbVPKcOpt+vA4uEK+xEx4qXPnAthsPsxiXkw=";
   };
 
@@ -36,7 +35,7 @@ buildDotnetModule {
       and compatibility with existing Redis clients
     '';
     homepage = "https://microsoft.github.io/garnet/";
-    changelog = "https://github.com/microsoft/garnet/releases/tag/v${garnet.version}";
+    changelog = "https://github.com/microsoft/garnet/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ getchoo ];
   };
