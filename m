From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] check-meta: filter nulls out of {maintainers,teams}Position
Date: Thu, 08 May 2025 06:51:57 +0000
Message-ID: <405141.patch.c7dcba88189c@nixpkgs.nixlore.dev>
In-Reply-To: <405141@nixpkgs.nixlore.dev>
References: <405141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405141/commits/c7dcba88189c2b757dbed5a2a3b2c5ace5a77926
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that Nix checks for this when it's querying meta:

https://github.com/NixOS/nix/blob/2.18.8/src/nix-env/nix-env.cc#L963
---
 pkgs/stdenv/generic/check-meta.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 57cbc175d201..739fe39394cb 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -26,6 +26,7 @@ let
     isAttrs
     isString
     mapAttrs
+    filterAttrs
     ;
 
   inherit (lib.lists)
@@ -593,11 +594,12 @@ let
         )
       ] ++ optional (hasOutput "man") "man";
     }
-    // {
-      # CI scripts look at these to determine pings.
+    // (filterAttrs (_: v: v != null) {
+      # CI scripts look at these to determine pings. Note that we should filter nulls out of this,
+      # or nix-env complains: https://github.com/NixOS/nix/blob/2.18.8/src/nix-env/nix-env.cc#L963
       maintainersPosition = builtins.unsafeGetAttrPos "maintainers" (attrs.meta or { });
       teamsPosition = builtins.unsafeGetAttrPos "teams" (attrs.meta or { });
-    }
+    })
     // attrs.meta or { }
     # Fill `meta.position` to identify the source location of the package.
     // optionalAttrs (pos != null) {
