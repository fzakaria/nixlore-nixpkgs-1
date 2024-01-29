From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] lazymc: fix build on aarch64-darwin
Date: Mon, 29 Jan 2024 21:28:52 +0000
Message-ID: <284842.patch.76d1e0411a2e@nixpkgs.nixlore.dev>
In-Reply-To: <284842@nixpkgs.nixlore.dev>
References: <284842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284842/commits/76d1e0411a2eff222d50007e8fcae8ae1f7db8b9
X-GitHub-Login: gaurang-ingale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1345ba6cd28398d878e6c8641a97fbb9c904c65a)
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
