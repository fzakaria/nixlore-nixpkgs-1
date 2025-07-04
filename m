From: "Septias" <scoreplayer2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: fix several typos
Date: Fri, 04 Jul 2025 07:13:23 +0000
Message-ID: <422318.patch.d779a7da4aa7@nixpkgs.nixlore.dev>
In-Reply-To: <422318@nixpkgs.nixlore.dev>
References: <422318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422318/commits/d779a7da4aa7baaa29de5ea583889f65c70c1925
X-GitHub-Login: Septias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/fixed-points.nix     | 6 ++++--
 pkgs/top-level/stage.nix | 2 +-
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
index e73cc7ec3dac..5f5b707debae 100644
--- a/lib/fixed-points.nix
+++ b/lib/fixed-points.nix
@@ -175,7 +175,8 @@ rec {
     }
     ```
 
-    where `prev` refers to the result of the original function to `final`, and `final` is the result of the composition of the overlay and the original function.
+    where `prev` refers to the result of the original function applied to `final`,
+    and `final` is the result of the composition of the overlay and the original function.
 
     Applying an overlay is done with `extends`:
 
@@ -205,7 +206,8 @@ rec {
     ```
 
     :::{.note}
-    The argument to the given fixed-point function after applying an overlay will *not* refer to its own return value, but rather to the value after evaluating the overlay function.
+    The argument to the given fixed-point function after applying an overlay will *not* refer to its own return value,
+    but rather to the value after evaluating the overlay function.
 
     The given fixed-point function is called with a separate argument than if it was evaluated with `lib.fix`.
     :::
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 2334242238d5..72e932eaccd2 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -201,7 +201,7 @@ let
       ;
   };
 
-  # stdenvOverrides is used to avoid having multiple of versions
+  # stdenvOverrides is used to avoid having multiple versions
   # of certain dependencies that were used in bootstrapping the
   # standard environment.
   stdenvOverrides = self: super: (super.stdenv.overrides or (_: _: { })) self super;
