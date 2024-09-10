From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] Hopefully this fixes the error
Date: Tue, 10 Sep 2024 17:51:10 +0000
Message-ID: <341067.patch.fd40d60c1688@nixpkgs.nixlore.dev>
In-Reply-To: <341067@nixpkgs.nixlore.dev>
References: <341067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341067/commits/fd40d60c1688d3a3aed51c21a505e1c0acd1f284
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gist.github.com/GrahamcOfBorg/6627bea2a8da597c22b94008d04f29e2

>        error: Unsupported guest system aarch64-linux for host x86_64-darwin, supported: x86_64-linux
---
 pkgs/top-level/impure.nix  | 2 +-
 pkgs/top-level/release.nix | 2 --
 2 files changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/top-level/impure.nix b/pkgs/top-level/impure.nix
index 7f0099b254f0..e92b12cec4ee 100644
--- a/pkgs/top-level/impure.nix
+++ b/pkgs/top-level/impure.nix
@@ -86,6 +86,6 @@ assert args ? system -> !(args ? localSystem);
 
 import ./. (builtins.removeAttrs args [ "system" ] // {
   inherit config overlays localSystem;
-} // (if ((localSystem.system or localSystem) == "x86_64-linux" || (localSystem.system or localSystem) == "aarch64-linux") then {
+} // (if ((localSystem.system or localSystem) == "x86_64-linux") then {
   crossSystem = { config = "aarch64-unknown-linux-gnu"; };
   } else {}) )
diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index 0140f0bd9d6a..75c37e77e599 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -244,7 +244,6 @@ let
               jobs.vim.x86_64-darwin
               jobs.inkscape.x86_64-darwin
               jobs.qt5.qtmultimedia.x86_64-darwin
-              jobs.darwin.linux-builder.x86_64-darwin
               /*
               jobs.tests.cc-wrapper.default.x86_64-darwin
               jobs.tests.cc-wrapper.llvmPackages.clang.x86_64-darwin
@@ -270,7 +269,6 @@ let
               jobs.vim.aarch64-darwin
               jobs.inkscape.aarch64-darwin
               jobs.qt5.qtmultimedia.aarch64-darwin
-              jobs.darwin.linux-builder.aarch64-darwin
               /* consider adding tests, as suggested above for x86_64-darwin */
             ];
         };
