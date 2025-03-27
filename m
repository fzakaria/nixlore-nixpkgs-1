From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hydra: fix nix-eval-jobs override
Date: Thu, 27 Mar 2025 23:11:29 +0000
Message-ID: <393858.patch.80d30a07644a@nixpkgs.nixlore.dev>
In-Reply-To: <393858@nixpkgs.nixlore.dev>
References: <393858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393858/commits/80d30a07644a805dd06fbd05d1036674df2a3bde
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

broken by the bump to 2.26 in 34d86191d7e712b679c9677039b205801a7fc0bf
---
 pkgs/by-name/hy/hydra/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/hy/hydra/package.nix b/pkgs/by-name/hy/hydra/package.nix
index d77fcd597f30..97b43eed7620 100644
--- a/pkgs/by-name/hy/hydra/package.nix
+++ b/pkgs/by-name/hy/hydra/package.nix
@@ -46,6 +46,7 @@
 , fetchFromGitHub
 , nixosTests
 , unstableGitUpdater
+, nixVersions
 }:
 
 let
@@ -124,7 +125,9 @@ let
       ];
   };
 
-  nix-eval-jobs' = nix-eval-jobs.overrideAttrs (_: {
+  nix-eval-jobs' = (nix-eval-jobs.override {
+    nix = nixVersions.nix_2_25;
+  }).overrideAttrs (_: {
     version = "2.25.0-unstable-2025-02-13";
     src = fetchFromGitHub {
       owner = "nix-community";
