From: "Johannes Kirschbauer" <hsjobeki+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Apply suggestions from code review
Date: Mon, 08 Jul 2024 09:10:18 +0000
Message-ID: <325479.patch.b8c8cbbbdf66@nixpkgs.nixlore.dev>
In-Reply-To: <325479@nixpkgs.nixlore.dev>
References: <325479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325479/commits/b8c8cbbbdf66809daacb459e08f4a7d06b6ace73
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Hensing <roberth@users.noreply.github.com>
---
 lib/fixed-points.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
index 429ea7720056..c8d2d1f03acb 100644
--- a/lib/fixed-points.nix
+++ b/lib/fixed-points.nix
@@ -347,7 +347,7 @@ rec {
 
     : Each overlay function takes two arguments, by convention `final` and `prev`, and returns an attribute set.
       - `final` is the result of the fixed-point function, with all overlays applied.
-      - `prev` is the result of the previous overlay function.
+      - `prev` is the result of the previous overlay function(s).
 
     # Type
 
@@ -356,9 +356,9 @@ rec {
     let
       #               final      prev
       #                 ↓          ↓
-      OverlayFn :: ( { ... } -> { ... } -> { ... } );
+      OverlayFn = { ... } -> { ... } -> { ... };
     in
-      composeManyExtensions :: [ OverlayFn ] -> OverlayFn
+      composeManyExtensions :: ListOf OverlayFn -> OverlayFn
     ```
 
     # Examples
@@ -368,7 +368,7 @@ rec {
     ```nix
     let
       # The "original function" that is extended by the overlays.
-      # Note that it doesn't have prev: as argument since it can be thought of as the first function.
+      # Note that it doesn't have prev: as argument since no overlay function precedes it.
       original = final: { a = 1; };
 
       # Each overlay function has 'final' and 'prev' as arguments.
