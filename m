From: "Lucas Bergman" <lucas@bergmans.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] moneydance: add 'jvmFlags'
Date: Fri, 16 Feb 2024 12:49:55 +0000
Message-ID: <289274.patch.388a736c162a@nixpkgs.nixlore.dev>
In-Reply-To: <289274@nixpkgs.nixlore.dev>
References: <289274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289274/commits/388a736c162abfaa261dbf6a13399fc78e582592
X-GitHub-Login: philipp-baumann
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
 
