From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lazymc: fix build on aarch64-darwin
Date: Mon, 23 Oct 2023 18:53:26 +0000
Message-ID: <263005.patch.1345ba6cd283@nixpkgs.nixlore.dev>
In-Reply-To: <263005@nixpkgs.nixlore.dev>
References: <263005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263005/commits/1345ba6cd28398d878e6c8641a97fbb9c904c65a
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lazymc/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/la/lazymc/package.nix b/pkgs/by-name/la/lazymc/package.nix
index 71a8fb45fee9..ea79235245f3 100644
--- a/pkgs/by-name/la/lazymc/package.nix
+++ b/pkgs/by-name/la/lazymc/package.nix
@@ -2,6 +2,8 @@
   lib
 , rustPlatform
 , fetchFromGitHub
+, stdenv
+, darwin
 , nix-update-script
 }:
 
@@ -23,6 +25,10 @@ rustPlatform.buildRustPackage rec {
     };
   };
 
+  buildInputs = lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk.frameworks.CoreServices
+  ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
