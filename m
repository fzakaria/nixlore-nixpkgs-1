From: "Keegan Carruthers-Smith" <keegan.csmith@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] src-cli: avoid need for networking in passthru.tests
Date: Wed, 18 Jun 2025 10:40:29 +0000
Message-ID: <417799.patch.eb5f9a4ff939@nixpkgs.nixlore.dev>
In-Reply-To: <417799@nixpkgs.nixlore.dev>
References: <417799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417799/commits/eb5f9a4ff939a1d9983a70a2b5187a48063aeb9e
X-GitHub-Login: keegancsmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The -client-only will just print the local version. Additionally it
won't fail if the binary is out of date.
---
 pkgs/by-name/sr/src-cli/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/sr/src-cli/package.nix b/pkgs/by-name/sr/src-cli/package.nix
index d7e80f91e5a0..f7df125984b8 100644
--- a/pkgs/by-name/sr/src-cli/package.nix
+++ b/pkgs/by-name/sr/src-cli/package.nix
@@ -35,12 +35,10 @@ buildGoModule rec {
     "-X=github.com/sourcegraph/src-cli/internal/version.BuildTag=${version}"
   ];
 
-  __darwinAllowLocalNetworking = true;
-
   passthru.tests = {
     version = testers.testVersion {
       package = src-cli;
-      command = "src version || true";
+      command = "src version -client-only";
     };
   };
 
