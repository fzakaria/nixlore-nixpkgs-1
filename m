From: "Ben Millwood" <thebenmachine+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] factorio: fix space-age backport
Date: Tue, 22 Oct 2024 00:39:21 +0000
Message-ID: <350379.patch.4ba06b6a1b94@nixpkgs.nixlore.dev>
In-Reply-To: <350379@nixpkgs.nixlore.dev>
References: <350379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350379/commits/4ba06b6a1b94ece8ae739bca145ffc6035901ef9
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

space-age needs to be based on `factorio_2`, not `factorio`
---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f028ccd20173..636b705e2b5c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36654,9 +36654,9 @@ with pkgs;
 
   # there is no factorio_2-demo
 
-  factorio-space-age = factorio.override { releaseType = "expansion"; };
+  factorio-space-age = factorio_2.override { releaseType = "expansion"; };
 
-  factorio-space-age-experimental = factorio.override { releaseType = "expansion"; experimental = true; };
+  factorio-space-age-experimental = factorio_2.override { releaseType = "expansion"; experimental = true; };
 
   factorio-mods = callPackage ../games/factorio/mods.nix { };
 
