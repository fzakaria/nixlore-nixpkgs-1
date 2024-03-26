From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] steampipe: enable and skip some tests on darwin
Date: Tue, 26 Mar 2024 11:29:15 +0000
Message-ID: <299160.patch.26f559805907@nixpkgs.nixlore.dev>
In-Reply-To: <299160@nixpkgs.nixlore.dev>
References: <299160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299160/commits/26f559805907a466a5a23c15ec3ae6d06fcf585e
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steampipe/package.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/steampipe/package.nix b/pkgs/by-name/st/steampipe/package.nix
index d14aed0d376d..017c37d95c44 100644
--- a/pkgs/by-name/st/steampipe/package.nix
+++ b/pkgs/by-name/st/steampipe/package.nix
@@ -4,7 +4,6 @@
   installShellFiles,
   lib,
   nix-update-script,
-  stdenv,
   steampipe,
   testers,
 }:
@@ -36,8 +35,18 @@ buildGoModule rec {
 
   ldflags = [ "-s" "-w" ];
 
-  # panic: could not create backups directory: mkdir /var/empty/.steampipe: operation not permitted
-  doCheck = !stdenv.isDarwin;
+  doCheck = true;
+
+  checkFlags =
+    let
+      skippedTests = [
+        # panic: could not create backups directory: mkdir /var/empty/.steampipe: operation not permitted
+        "TestTrimBackups"
+        # Skip tests that require network access
+        "TestIsPortBindable"
+      ];
+    in
+    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
 
   postInstall = ''
     INSTALL_DIR=$(mktemp -d)
