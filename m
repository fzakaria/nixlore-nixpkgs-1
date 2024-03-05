From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fetchurl: Add support for custom unpackCmd argument
Date: Tue, 05 Mar 2024 13:05:10 +0000
Message-ID: <293498.patch.1784bbdacb77@nixpkgs.nixlore.dev>
In-Reply-To: <293498@nixpkgs.nixlore.dev>
References: <293498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293498/commits/1784bbdacb77e06c0cc316bec575045ed86d77fe
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index 2bdacb2f341f..ec3424743d50 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -120,6 +120,9 @@ in
 
   # Additional packages needed as part of a fetch
   nativeBuildInputs ? [ ],
+
+  # Custom unpack command for fetchers based on fetchurl
+  unpackCmd ? null
 }@args:
 
 let
@@ -270,6 +273,7 @@ stdenvNoCC.mkDerivation (
     inherit curlOpts;
     curlOptsList = lib.escapeShellArgs curlOptsList;
     inherit
+      unpackCmd
       showURLs
       mirrorsFile
       postFetch
