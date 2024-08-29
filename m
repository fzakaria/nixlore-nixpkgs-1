From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildDotnetModule: Add arg to allow private deps by using fetchurlBoot
Date: Thu, 29 Aug 2024 10:02:24 +0000
Message-ID: <338149.patch.c6fea6151725@nixpkgs.nixlore.dev>
In-Reply-To: <338149@nixpkgs.nixlore.dev>
References: <338149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338149/commits/c6fea61517254529dbf3d980431ae600ad274a8c
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch adds a argument to the buildDotnetModule which makes the
internal mkNugetDeps function use fetchurlBoot rather than fetchurl,
because the former allows using a netrc file.

Signed-off-by: Marcel Müller <neikos@neikos.email>
Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 .../dotnet/build-dotnet-module/default.nix    | 21 ++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
index c8ad6a174ce5..1d8537910abd 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/default.nix
+++ b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
@@ -87,6 +87,9 @@ let
       dotnet-sdk ? dotnetCorePackages.sdk_6_0,
       # The dotnet runtime to use.
       dotnet-runtime ? dotnetCorePackages.runtime_6_0,
+
+      # TODO
+      allowPrivateDeps ? false,
       ...
     }@args:
     let
@@ -107,12 +110,28 @@ let
         dotnetFixupHook
         ;
 
+      _mkNugetDeps = if allowPrivateDeps
+        then mkNugetDeps.override {
+          fetchurl = { url, hash ? null, sha256 ? null, ... }:
+          let
+            sha = if (builtins.isNull hash) then
+              sha256
+            else
+              hash;
+          in
+          builtins.fetchurl {
+            inherit url;
+            sha256 = sha;
+          };
+        }
+        else mkNugetDeps;
+
       _nugetDeps =
         if (nugetDeps != null) then
           if lib.isDerivation nugetDeps then
             nugetDeps
           else
-            mkNugetDeps {
+            _mkNugetDeps {
               inherit name;
               sourceFile = nugetDeps;
             }
