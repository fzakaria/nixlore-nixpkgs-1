From: "Lucas Bergman" <lucas@bergmans.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] moneydance: add 'jvmFlags'
Date: Thu, 25 Jan 2024 21:18:16 +0000
Message-ID: <283860.patch.d3bca4cb5d79@nixpkgs.nixlore.dev>
In-Reply-To: <283860@nixpkgs.nixlore.dev>
References: <283860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283860/commits/d3bca4cb5d79f22e8abc537cb0a8f9cfe746cd56
X-GitHub-Login: lucasbergman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An example use case is that Java/Swing UIs, including Moneydance, are
often difficult to use on very high-resolution screens but can be fixed by
adding something like `-Dsun.java2d.uiScale=2` to JVM flags.
---
 pkgs/by-name/mo/moneydance/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/moneydance/package.nix b/pkgs/by-name/mo/moneydance/package.nix
index 44bd8c220412..5222684f706b 100644
--- a/pkgs/by-name/mo/moneydance/package.nix
+++ b/pkgs/by-name/mo/moneydance/package.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchzip, makeWrapper, openjdk21, openjfx21, }:
+{ lib, stdenv, fetchzip, makeWrapper, openjdk21, openjfx21, jvmFlags ? [ ] }:
 let jdk = openjdk21.override { enableJavaFX = true; };
 in stdenv.mkDerivation (finalAttrs: {
   pname = "moneydance";
@@ -27,7 +27,7 @@ in stdenv.mkDerivation (finalAttrs: {
       "javafx.swing,javafx.controls,javafx.graphics"
       "-classpath"
       "${placeholder "out"}/libexec/*"
-    ] ++ [ "Moneydance" ];
+    ] ++ jvmFlags ++ [ "Moneydance" ];
   in ''
     runHook preInstall
 
