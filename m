From: "Jan Praczyk" <jan@jpraczyk.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] espup: Fix darwin build
Date: Wed, 18 Oct 2023 10:28:31 +0000
Message-ID: <261796.patch.1a2cb669d998@nixpkgs.nixlore.dev>
In-Reply-To: <261796@nixpkgs.nixlore.dev>
References: <261796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261796/commits/1a2cb669d9980925d2ec1999f6ffa3f08e2a9abb
X-GitHub-Login: jpraczyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds missing SystemConfiguration framework dependency.
---
 pkgs/development/tools/espup/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/espup/default.nix b/pkgs/development/tools/espup/default.nix
index 927f002e547a..97efd1939eeb 100644
--- a/pkgs/development/tools/espup/default.nix
+++ b/pkgs/development/tools/espup/default.nix
@@ -39,6 +39,7 @@ rustPlatform.buildRustPackage rec {
   ] ++ lib.optionals stdenv.isDarwin [
     darwin.apple_sdk.frameworks.CoreFoundation
     darwin.apple_sdk.frameworks.Security
+    darwin.apple_sdk.frameworks.SystemConfiguration
   ];
 
   env = {
