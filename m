From: "Alex Mason" <git@axman6.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atac: add SystemConfiguration framework as a dependency on Darwin
Date: Tue, 23 Apr 2024 00:43:43 +0000
Message-ID: <306142.patch.8fd173c977e7@nixpkgs.nixlore.dev>
In-Reply-To: <306142@nixpkgs.nixlore.dev>
References: <306142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306142/commits/8fd173c977e7656599693998fb2bde942aed0afc
X-GitHub-Login: axman6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atac/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/at/atac/package.nix b/pkgs/by-name/at/atac/package.nix
index 5ea7cbf56d2e..f236413f3384 100644
--- a/pkgs/by-name/at/atac/package.nix
+++ b/pkgs/by-name/at/atac/package.nix
@@ -30,6 +30,7 @@ rustPlatform.buildRustPackage rec {
     ]
     ++ lib.optionals stdenv.isDarwin [
       darwin.apple_sdk.frameworks.Security
+      darwin.apple_sdk.frameworks.SystemConfiguration
     ];
 
   env = {
