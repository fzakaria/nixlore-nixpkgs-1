From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] mycelium: add versionCheckHook
Date: Tue, 20 Aug 2024 17:01:13 +0000
Message-ID: <336112.patch.2ecaac955086@nixpkgs.nixlore.dev>
In-Reply-To: <336112@nixpkgs.nixlore.dev>
References: <336112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336112/commits/2ecaac9550868ce151e74ce211d16d07ec548c2a
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/my/mycelium/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/my/mycelium/package.nix b/pkgs/by-name/my/mycelium/package.nix
index e2a55df2a16a..dd5202cdbfc5 100644
--- a/pkgs/by-name/my/mycelium/package.nix
+++ b/pkgs/by-name/my/mycelium/package.nix
@@ -6,6 +6,7 @@
 , darwin
 , nixosTests
 , nix-update-script
+, versionCheckHook
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -28,11 +29,14 @@ rustPlatform.buildRustPackage rec {
     };
   };
 
+  nativeBuildInputs = [ versionCheckHook ];
   buildInputs = lib.optionals stdenv.isDarwin [
     darwin.apple_sdk.frameworks.Security
     darwin.apple_sdk.frameworks.SystemConfiguration
   ];
 
+  doInstallCheck = true;
+
   env = {
     OPENSSL_NO_VENDOR = 1;
     OPENSSL_LIB_DIR = "${lib.getLib openssl}/lib";
