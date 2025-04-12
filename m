From: "Patrick Hobusch" <patrick@hobusch.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [Backport release-24.11] authentik: Add missing dependency on bash
Date: Sat, 12 Apr 2025 12:01:10 +0000
Message-ID: <398125.patch.a2146d0faa25@nixpkgs.nixlore.dev>
In-Reply-To: <398125@nixpkgs.nixlore.dev>
References: <398125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398125/commits/a2146d0faa25ae734495ecb74ecfc8001e2683ba
X-GitHub-Login: pathob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0c540cba1c2767d2a65029aafcc1b65a89959b30)

Reason: Package is currently not able to execute without missing
dependency on bash.
---
 pkgs/by-name/au/authentik/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
index 552c128d38fa..108073ed580f 100644
--- a/pkgs/by-name/au/authentik/package.nix
+++ b/pkgs/by-name/au/authentik/package.nix
@@ -7,6 +7,7 @@
   buildNpmPackage,
   buildGoModule,
   runCommand,
+  bash,
   chromedriver,
   openapi-generator-cli,
   nodejs,
@@ -340,6 +341,8 @@ stdenvNoCC.mkDerivation {
   pname = "authentik";
   inherit src version;
 
+  buildInputs = [ bash ];
+
   postPatch = ''
     rm Makefile
     patchShebangs lifecycle/ak
