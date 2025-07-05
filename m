From: "paumr" <paum@bdisk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] icann-rdap: 0.0.22 -> 0.0.23
Date: Sat, 05 Jul 2025 15:33:36 +0000
Message-ID: <422729.patch.788284bef556@nixpkgs.nixlore.dev>
In-Reply-To: <422729@nixpkgs.nixlore.dev>
References: <422729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422729/commits/788284bef5569f04c0d27030e98c8bf386d97dbd
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/icann-rdap/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ic/icann-rdap/package.nix b/pkgs/by-name/ic/icann-rdap/package.nix
index b4fe5460059f..1893b5a1dbee 100644
--- a/pkgs/by-name/ic/icann-rdap/package.nix
+++ b/pkgs/by-name/ic/icann-rdap/package.nix
@@ -9,24 +9,23 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "icann-rdap";
-  version = "0.0.22";
+  version = "0.0.23";
 
   src = fetchFromGitHub {
     owner = "icann";
     repo = "icann-rdap";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-J8uvFTjFY7YrohxlD7UwzrQUUoHHEb5mzZoQ64XUQHY=";
+    hash = "sha256-1e8r8JkRUokleQnDzxYLClC82R4HXlctNXxfSN3DicY=";
   };
 
-  cargoHash = "sha256-2R6GrcuksEOk8GiVkFhMljS12V2n0J1rCw9MCOtwMjA=";
+  cargoHash = "sha256-4PFLQeLMcUYEK2v0dR0EmHUcqtRqZ3UamFVOzUNAPwE=";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ openssl ];
 
   env.OPENSSL_NO_VENDOR = true;
 
-  # https://github.com/icann/icann-rdap/issues/138
-  doCheck = !stdenv.hostPlatform.isDarwin;
+  __darwinAllowLocalNetworking = true;
 
   meta = {
     description = "Official ICANN RDAP tools, containing cli client and server";
