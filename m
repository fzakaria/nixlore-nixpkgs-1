From: "Anton Tetov" <anton@tetov.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] karakeep: 0.24.1->0.25.0
Date: Fri, 13 Jun 2025 16:25:37 +0000
Message-ID: <416487.patch.d434f81f7152@nixpkgs.nixlore.dev>
In-Reply-To: <416487@nixpkgs.nixlore.dev>
References: <416487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416487/commits/d434f81f7152ddce26e033d2ac78586a6c4d9c68
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/karakeep/package.nix               |  6 +++---
 .../ka/karakeep/patches/use-local-font.patch       | 14 ++++++++------
 2 files changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ka/karakeep/package.nix b/pkgs/by-name/ka/karakeep/package.nix
index f95843409dac..969f0297cb24 100644
--- a/pkgs/by-name/ka/karakeep/package.nix
+++ b/pkgs/by-name/ka/karakeep/package.nix
@@ -15,13 +15,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "karakeep";
-  version = "0.24.1";
+  version = "0.25.0";
 
   src = fetchFromGitHub {
     owner = "karakeep-app";
     repo = "karakeep";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eiDTNMB/CipAR3FkUqPUGYdTAC6lSxT9gRXPQJLx5YE=";
+    hash = "sha256-eAiRvesUZIwTaj7CSxtI4rkGlTkgVjbzzwjYaXlhSuo=";
   };
 
   patches = [
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
       '';
     };
 
-    hash = "sha256-2n61uKdT9Q1fobpHunRhC3Eql3fqsV+DcyaEGjYDOyY=";
+    hash = "sha256-yf8A0oZ0Y4A5k7gfinIU02Lbqp/ygyvIBlldS0pv5+0=";
   };
   buildPhase = ''
     runHook preBuild
diff --git a/pkgs/by-name/ka/karakeep/patches/use-local-font.patch b/pkgs/by-name/ka/karakeep/patches/use-local-font.patch
index 74ae897beb0f..aada2e82a2cc 100644
--- a/pkgs/by-name/ka/karakeep/patches/use-local-font.patch
+++ b/pkgs/by-name/ka/karakeep/patches/use-local-font.patch
@@ -12,17 +12,19 @@ See similar patches:
 @@ -1,5 +1,5 @@
  import type { Metadata } from "next";
 -import { Inter } from "next/font/google";
-+import localFont from 'next/font/local';
-
++import localFont from "next/font/local";
+ import { NuqsAdapter } from "nuqs/adapters/next/app";
+ 
  import "@karakeep/tailwind-config/globals.css";
-
-@@ -13,9 +13,10 @@ import { ReactQueryDevtools } from "@tanstack/react-query-devtools";
-
+@@ -14,9 +14,10 @@ import { ReactQueryDevtools } from "@tanstack/react-query-devtools";
+ 
  import { clientConfig } from "@karakeep/shared/config";
-
+ 
 -const inter = Inter({
 +const inter = localFont({
    subsets: ["latin"],
    fallback: ["sans-serif"],
 +  src: "./fonts/InterVariable.ttf",
  });
+ 
+ export const metadata: Metadata = {
