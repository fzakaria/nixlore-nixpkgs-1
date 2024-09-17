From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tests: avoid copying `.git` into the store
Date: Tue, 17 Sep 2024 09:52:46 +0000
Message-ID: <342498.patch.493442c470b9@nixpkgs.nixlore.dev>
In-Reply-To: <342498@nixpkgs.nixlore.dev>
References: <342498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342498/commits/493442c470b9a1b0fe638487ad94d10cdf522766
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/release/default.nix | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/test/release/default.nix b/pkgs/test/release/default.nix
index 2ab730b5c482..3427b28d5370 100644
--- a/pkgs/test/release/default.nix
+++ b/pkgs/test/release/default.nix
@@ -15,6 +15,19 @@ pkgs.runCommand "all-attrs-eval-under-tryEval" {
     pkgs.gitMinimal
   ] ++ lib.optional pkgs.stdenv.isLinux pkgs.inotify-tools;
   strictDeps = true;
+
+  src = with lib.fileset; toSource {
+    root = pkgs-path;
+    fileset = unions [
+      ./default.nix
+      ./doc
+      ./lib
+      ./maintainers
+      ./nixos
+      ./pkgs
+      ./.version
+    ];
+  };
 }
 ''
   datadir="${nix}/share"
@@ -31,15 +44,8 @@ pkgs.runCommand "all-attrs-eval-under-tryEval" {
 
   nix-store --init
 
-  cp -r ${pkgs-path}/lib lib
-  cp -r ${pkgs-path}/pkgs pkgs
-  cp -r ${pkgs-path}/default.nix default.nix
-  cp -r ${pkgs-path}/nixos nixos
-  cp -r ${pkgs-path}/maintainers maintainers
-  cp -r ${pkgs-path}/.version .version
-  cp -r ${pkgs-path}/doc doc
   echo "Running pkgs/top-level/release-attrpaths-superset.nix"
-  nix-instantiate --eval --strict --json pkgs/top-level/release-attrpaths-superset.nix -A names > /dev/null
+  nix-instantiate --eval --strict --json $src/pkgs/top-level/release-attrpaths-superset.nix -A names > /dev/null
 
   mkdir $out
   echo success > $out/${nix.version}
