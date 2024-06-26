From: "Judson Lester" <nyarly@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lorri: 1.6.0 -> 1.7.0
Date: Wed, 26 Jun 2024 21:31:17 +0000
Message-ID: <322749.patch.f00c486f9aa1@nixpkgs.nixlore.dev>
In-Reply-To: <322749@nixpkgs.nixlore.dev>
References: <322749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322749/commits/f00c486f9aa1f72e13686dc2e0a23256cb321d39
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing superfluous binding for `gitRev`
---
 pkgs/tools/misc/lorri/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/lorri/default.nix b/pkgs/tools/misc/lorri/default.nix
index 4dd56ce26d25..c20c1c5aee51 100644
--- a/pkgs/tools/misc/lorri/default.nix
+++ b/pkgs/tools/misc/lorri/default.nix
@@ -15,7 +15,6 @@ let
   # It will copy some required files if necessary.
   # Also don’t forget to run `nix-build -A lorri.tests`
   version = "1.7.0";
-  gitRev = version;
   sha256 = "sha256-pGNhhEBHyWhTaW24dHrxAvpb/qr5RPbHXRwDZx6Rf74=";
   cargoSha256 = "sha256-ENZATiBhoO+N6NpSknOWpvsatkaYb4mS/E63XNRXfMU=";
 
@@ -26,7 +25,7 @@ in (rustPlatform.buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "nix-community";
     repo = pname;
-    rev = gitRev;
+    rev = version;
     inherit sha256;
   };
 
