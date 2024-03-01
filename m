From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] chromium: unbreak overwritten `gn`
Date: Fri, 01 Mar 2024 19:24:10 +0000
Message-ID: <292640.patch.27a7dd0c9850@nixpkgs.nixlore.dev>
In-Reply-To: <292640@nixpkgs.nixlore.dev>
References: <292640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292640/commits/27a7dd0c9850d5cfc6a78209e98d86ec2d441417
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of 6de0b4ce3f0ef1aa8a298a7af0bef36b02e2f8c5 (more of less).
Since this hasn't been backported before branch-off and prevents
building our overwritten gn on 23.11 with gn 2024-01-22 (chromium M122).
---
 pkgs/applications/networking/browsers/chromium/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index 9da0f725ed56..438e142995ea 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -58,6 +58,12 @@ let
         src = fetchgit {
           inherit (upstream-info.deps.gn) url rev hash;
         };
+        # Backport of https://github.com/NixOS/nixpkgs/commit/6de0b4ce3f0ef1aa8a298a7af0bef36b02e2f8c5 (more of less).
+        # Since this hasn't been backported before branch-off and prevents building our overwritten gn on 23.11 with
+        # gn 2024-01-22 (chromium M122).
+        env = oldAttrs.env or {} // {
+          NIX_CFLAGS_COMPILE = (oldAttrs.env.NIX_CFLAGS_COMPILE or "") + " -Wno-error";
+        };
       });
       recompressTarball = callPackage ./recompress-tarball.nix { };
     });
