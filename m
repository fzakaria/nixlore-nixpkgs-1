From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] OWNERS, teams: jetbrains: add theCapypara, create jetbrains team
Date: Fri, 13 Dec 2024 10:19:50 +0000
Message-ID: <364861.patch.7c49f4f5e717@nixpkgs.nixlore.dev>
In-Reply-To: <364861@nixpkgs.nixlore.dev>
References: <364861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364861/commits/7c49f4f5e7177f7c84a0033472efc73555ae7e79
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/OWNERS                                       |  2 +-
 maintainers/team-list.nix                       | 10 ++++++++++
 pkgs/applications/editors/jetbrains/default.nix |  2 +-
 3 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/ci/OWNERS b/ci/OWNERS
index ce8ceadd5657..35edeaf6cf77 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -223,7 +223,7 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 /pkgs/top-level/java-packages.nix @NixOS/java
 
 # Jetbrains
-/pkgs/applications/editors/jetbrains @edwtjo @leona-ya
+/pkgs/applications/editors/jetbrains @edwtjo @leona-ya @theCapypara
 
 # Licenses
 /lib/licenses.nix @alyssais
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 51911841fa4c..c240279cfa50 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -537,6 +537,16 @@ with lib.maintainers;
     enableFeatureFreezePing = true;
   };
 
+  jetbrains = {
+    members = [
+      edwtjo
+      leona
+      theCapypara
+    ];
+    shortName = "Jetbrains";
+    scope = "Maintainers of the Jetbrains IDEs in nixpkgs";
+  };
+
   jitsi = {
     members = [
       cleeyv
diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index 244ca0a88db8..4b0828a47371 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -53,7 +53,7 @@ let
       + lib.optionalString meta.isOpenSource (
         if fromSource then " (built from source)" else " (patched binaries from jetbrains)"
       );
-    maintainers = map (x: lib.maintainers."${x}") meta.maintainers;
+    maintainers = lib.teams.jetbrains.members ++ map (x: lib.maintainers."${x}") meta.maintainers;
     license = if meta.isOpenSource then lib.licenses.asl20 else lib.licenses.unfree;
     sourceProvenance =
       if fromSource then
