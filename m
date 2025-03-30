From: "qvalentin" <valentin.theodor@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/18] spliit: 1.16.0 -> 1.19.0-pre
Date: Sun, 30 Mar 2025 14:08:30 +0000
Message-ID: <394621.patch.c572fc7887df@nixpkgs.nixlore.dev>
In-Reply-To: <394621@nixpkgs.nixlore.dev>
References: <394621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394621/commits/c572fc7887df69f46e653a1152f42e99c89a9e06
X-GitHub-Login: qvalentin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

uses an unreleased version because the prisma update is required for the
nix build to work
---
 pkgs/by-name/sp/spliit/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sp/spliit/package.nix b/pkgs/by-name/sp/spliit/package.nix
index d7c56e675c98..51886b2d9804 100644
--- a/pkgs/by-name/sp/spliit/package.nix
+++ b/pkgs/by-name/sp/spliit/package.nix
@@ -8,22 +8,22 @@
   nixosTests,
 }:
 
-buildNpmPackage rec {
+buildNpmPackage {
   pname = "spliit";
-  version = "1.16.0";
+  version = "1.19.0-pre";
 
   src = fetchFromGitHub {
     owner = "spliit-app";
     repo = "spliit";
-    tag = version;
-    hash = "sha256-vYNs8dYXZTWHySB3aaUcvXpoVIm7usNq7wb7WNrf+D4=";
+    rev = "fca040a44db2990adc67c039ef5d103328c9bd64";
+    hash = "sha256-aTl2j4p1p7IQZyaWFxxkAmVjHIDU07FDzKJ7A/t/ZtU=";
   };
 
   preBuild = ''
     prisma generate
   '';
 
-  npmDepsHash = "sha256-sd0/7ruNUFxUKTeTwx/v8Vc/G3llkXP6RSDE78h3qVU=";
+  npmDepsHash = "sha256-YxR3wQ5LDsmiVJgrX4KzeFXJuJBh9/w69UVYEeswTe0=";
 
   buildInputs = [
     openssl
