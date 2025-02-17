From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] grafana-loki: add updateScript
Date: Mon, 17 Feb 2025 00:30:35 +0000
Message-ID: <382699.patch.be4ad2d6436c@nixpkgs.nixlore.dev>
In-Reply-To: <382699@nixpkgs.nixlore.dev>
References: <382699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382699/commits/be4ad2d6436c19f8af7ae8f4da1219644191062a
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grafana-loki/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gr/grafana-loki/package.nix b/pkgs/by-name/gr/grafana-loki/package.nix
index a5f68648c243..e2febf9a7713 100644
--- a/pkgs/by-name/gr/grafana-loki/package.nix
+++ b/pkgs/by-name/gr/grafana-loki/package.nix
@@ -4,6 +4,7 @@
   buildGoModule,
   fetchFromGitHub,
   makeWrapper,
+  nix-update-script,
   nixosTests,
   systemd,
   testers,
@@ -42,12 +43,16 @@ buildGoModule rec {
       --prefix LD_LIBRARY_PATH : "${lib.getLib systemd}/lib"
   '';
 
-  passthru.tests = {
-    inherit (nixosTests) loki;
-    version = testers.testVersion {
-      command = "loki --version";
-      package = grafana-loki;
+  passthru = {
+    tests = {
+      inherit (nixosTests) loki;
+      version = testers.testVersion {
+        command = "loki --version";
+        package = grafana-loki;
+      };
     };
+
+    updateScript = nix-update-script { };
   };
 
   ldflags =
