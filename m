From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] gitit: set maintainers via hackage2nix exclusively
Date: Thu, 06 Jun 2024 10:54:52 +0000
Message-ID: <317711.patch.f6f1ac2ca90d@nixpkgs.nixlore.dev>
In-Reply-To: <317711@nixpkgs.nixlore.dev>
References: <317711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317711/commits/f6f1ac2ca90ded70091ea6a4315d47d8cff15a31
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/gitit/default.nix                  | 8 ++------
 .../haskell-modules/configuration-hackage2nix/main.yaml   | 2 ++
 pkgs/development/haskell-modules/hackage-packages.nix     | 4 +++-
 3 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/misc/gitit/default.nix b/pkgs/applications/misc/gitit/default.nix
index 45723c07dc6d..4a4d5d6c3c17 100644
--- a/pkgs/applications/misc/gitit/default.nix
+++ b/pkgs/applications/misc/gitit/default.nix
@@ -18,9 +18,5 @@ let
   static = haskell.lib.compose.justStaticExecutables plugins;
 
 in
-  static.overrideAttrs (drv: {
-    meta = drv.meta // {
-      maintainers = drv.meta.maintainers or []
-        ++ [ lib.maintainers.Profpatsch ];
-    };
-  })
+
+static
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index e3ea841b3ece..93eebf297e8e 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -390,6 +390,8 @@ package-maintainers:
     - cornelis
   poscat:
     - hinit
+  Profpatsch:
+    - gitit
   psibi:
     - path-pieces
     - persistent
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 59af7cdf0e59..23f3c5c2b433 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -124526,7 +124526,9 @@ self: {
        ];
        description = "Wiki using happstack, git or darcs, and pandoc";
        license = "GPL";
-       maintainers = [ lib.maintainers.sternenseemann ];
+       maintainers = [
+         lib.maintainers.Profpatsch lib.maintainers.sternenseemann
+       ];
      }) {};
 
   "gitlab-api" = callPackage
