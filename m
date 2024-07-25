From: "Albert Safin" <xzfcpw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libreoffice-collabora: remove passthru.srcs.{translations,help}
Date: Thu, 25 Jul 2024 11:28:52 +0000
Message-ID: <329877.patch.052fb5c48d1e@nixpkgs.nixlore.dev>
In-Reply-To: <329877@nixpkgs.nixlore.dev>
References: <329877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329877/commits/052fb5c48d1ef166f9f37017ca12bad263c8c175
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the evaluation error of libreoffice-collabora.passthru.srcs,
introduced in ab5bdfd3c67f ("libreoffice-collabora: init at 24.04.5-4").

It was an overlook to keep these attributes. Unlike the still/fresh
variants, the collabora variant fetches translations and help files from
git submodules of the main repository rather than from these tarballs.
---
 pkgs/applications/office/libreoffice/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
index 383485d14d7a..8a3bde81ac98 100644
--- a/pkgs/applications/office/libreoffice/default.nix
+++ b/pkgs/applications/office/libreoffice/default.nix
@@ -152,7 +152,7 @@ let
     flatten flip
     concatMapStrings concatStringsSep
     getDev getLib
-    optionals optionalString;
+    optionals optionalAttrs optionalString;
 
   fontsConf = makeFontsConf {
     fontDirectories = [
@@ -200,6 +200,7 @@ let
       }) // {
         inherit (x) md5name md5;
       }) srcsAttributes.deps;
+  } // optionalAttrs (variant != "collabora") {
     translations = fetchurl srcsAttributes.translations;
     help = fetchurl srcsAttributes.help;
   };
