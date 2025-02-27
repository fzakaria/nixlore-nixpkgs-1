From: "Sumner Evans" <sumner.evans@automattic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] matrix-synapse-unwrapped: add update script
Date: Thu, 27 Feb 2025 19:09:48 +0000
Message-ID: <385621.patch.24f6d9346d3a@nixpkgs.nixlore.dev>
In-Reply-To: <385621@nixpkgs.nixlore.dev>
References: <385621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385621/commits/24f6d9346d3a6ce01d1be807d2260c4b2523d72f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sumner Evans <sumner.evans@automattic.com>
(cherry picked from commit cdfbedc7c4ec98556431d17d73eeefbd7376215f)
---
 pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix b/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix
index 17190648c4cf..96b6b59cc9e9 100644
--- a/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix
+++ b/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix
@@ -9,7 +9,7 @@
   rustPlatform,
   rustc,
   nixosTests,
-  callPackage,
+  nix-update-script,
 }:
 
 let
@@ -174,6 +174,7 @@ python3.pkgs.buildPythonApplication rec {
     tests = { inherit (nixosTests) matrix-synapse matrix-synapse-workers; };
     inherit plugins;
     python = python3;
+    updateScript = nix-update-script { };
   };
 
   meta = with lib; {
