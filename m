From: "Christian Hessel" <c.hessel@shopware.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencommit: 3.2.7 -> 3.2.9
Date: Mon, 07 Jul 2025 12:00:25 +0000
Message-ID: <423185.patch.fcc6d4bbd7f9@nixpkgs.nixlore.dev>
In-Reply-To: <423185@nixpkgs.nixlore.dev>
References: <423185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423185/commits/fcc6d4bbd7f9180922e5ff60d1415749771bb6ff
X-GitHub-Login: Nickolaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencommit/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opencommit/package.nix b/pkgs/by-name/op/opencommit/package.nix
index df42e0e4eef1..450f4750a8ee 100644
--- a/pkgs/by-name/op/opencommit/package.nix
+++ b/pkgs/by-name/op/opencommit/package.nix
@@ -3,20 +3,26 @@
   buildNpmPackage,
   fetchFromGitHub,
   nix-update-script,
+  npm-lockfile-fix,
 }:
 
 buildNpmPackage rec {
   pname = "opencommit";
-  version = "3.2.7";
+  version = "3.2.9";
 
   src = fetchFromGitHub {
     owner = "di-sukharev";
     repo = "opencommit";
     rev = "v${version}";
-    hash = "sha256-vmVOrNwUsgB3iBvO8QhpJfI2OO0Kb9ZthcAXVaQ2cBM=";
+    hash = "sha256-nn+Whjs3qLXhydrELXzogr66H6btY/TPbmWT/MH6w+M=";
+    postFetch = ''
+      cd $out
+      # Fix lockfile issues with bundled dependencies
+      ${lib.getExe npm-lockfile-fix} package-lock.json
+    '';
   };
 
-  npmDepsHash = "sha256-F19xbiZoIC2JA+3rLqJBbFZvs2XbAk94F2borp/7gMo=";
+  npmDepsHash = "sha256-1lUMtQFGlM1Z2oQ4nktsePyce/EwAu75BbkBiqBrdnQ=";
 
   passthru.updateScript = nix-update-script { };
 
