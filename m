From: "belamu" <nixpcks@612211124.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] signal-export: increase version to 3.2.0
Date: Sat, 02 Nov 2024 10:56:14 +0000
Message-ID: <353086.patch.0f731eb8d1e3@nixpkgs.nixlore.dev>
In-Reply-To: <353086@nixpkgs.nixlore.dev>
References: <353086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353086/commits/0f731eb8d1e3a63d841ddb9d64292c1d73e794fc
X-GitHub-Login: belamu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/signal-export/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/si/signal-export/package.nix b/pkgs/by-name/si/signal-export/package.nix
index 93e82dbaf27d..44120afa331e 100644
--- a/pkgs/by-name/si/signal-export/package.nix
+++ b/pkgs/by-name/si/signal-export/package.nix
@@ -6,25 +6,26 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "signal-export";
-  version = "1.8.2";
+  version = "3.2.0";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-Hm0BVF2RUsxDacsAB3MJtk1t9FYmBPjeb5JzwaLkZ14=";
+    inherit version;
+    pname = "signal_export";
+    hash = "sha256-b0oJXUbJ9545oVMXBcM4MFjK3U3RiAT1lv9NUu6gF04=";
   };
 
   nativeBuildInputs = with python3.pkgs; [
-    setuptools-scm
+    pdm-backend
   ];
 
   propagatedBuildInputs = with python3.pkgs; [
-    setuptools
     typer
     beautifulsoup4
     emoji
     markdown
-    pysqlcipher3
+    pycryptodome
+    sqlcipher3-wheels
   ];
 
   passthru.updateScript = nix-update-script { };
