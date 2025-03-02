From: "Anton Tetov" <anton@tetov.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fetchFromBitbucket: add test, repro need for url escape
Date: Sun, 02 Mar 2025 20:02:39 +0000
Message-ID: <386460.patch.1ea957198f60@nixpkgs.nixlore.dev>
In-Reply-To: <386460@nixpkgs.nixlore.dev>
References: <386460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386460/commits/1ea957198f60f99c7a271ebf8c9026d520c8ceaf
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking into #29733
---
 pkgs/build-support/fetchbitbucket/default.nix |  1 +
 pkgs/build-support/fetchbitbucket/tests.nix   | 18 ++++++++++++++++++
 pkgs/test/default.nix                         |  1 +
 pkgs/top-level/all-packages.nix               |  4 +++-
 4 files changed, 23 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/build-support/fetchbitbucket/tests.nix

diff --git a/pkgs/build-support/fetchbitbucket/default.nix b/pkgs/build-support/fetchbitbucket/default.nix
index 9e64954bebff..17c4020719cf 100644
--- a/pkgs/build-support/fetchbitbucket/default.nix
+++ b/pkgs/build-support/fetchbitbucket/default.nix
@@ -12,6 +12,7 @@ lib.makeOverridable (
     {
       inherit name;
       url = "https://bitbucket.org/${owner}/${repo}/get/${rev}.tar.gz";
+      # url = "https://bitbucket.org/${owner}/${repo}/get/${lib.strings.escapeURL rev}.tar.gz";
       meta.homepage = "https://bitbucket.org/${owner}/${repo}/";
     }
     // removeAttrs args [
diff --git a/pkgs/build-support/fetchbitbucket/tests.nix b/pkgs/build-support/fetchbitbucket/tests.nix
new file mode 100644
index 000000000000..4e9b97b7e709
--- /dev/null
+++ b/pkgs/build-support/fetchbitbucket/tests.nix
@@ -0,0 +1,18 @@
+{ testers, fetchFromBitbucket, ... }:
+{
+  withEncodedWhitespace = testers.invalidateFetcherByDrvHash fetchFromBitbucket {
+    name = "withWhitespace";
+    owner = "tetov";
+    repo = "fetchbitbucket_tester";
+    rev = "tag%20with%20encoded%20spaces";
+    sha256 = "sha256-Nf1Cvbx7Sbab8EeSSBU5baLBiuFYiQtITED+f4tfjC0=";
+  };
+
+  withoutWhitespace = testers.invalidateFetcherByDrvHash fetchFromBitbucket {
+    name = "withoutWhitespace";
+    owner = "tetov";
+    repo = "fetchbitbucket_tester";
+    rev = "main";
+    sha256 = "sha256-eTd773gE1z4+Fl2YPBbbsrADD4Dr7sFGoOWgphXUhtE=";
+  };
+}
diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index 7804ea23b06e..ece627b900e6 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -129,6 +129,7 @@ with pkgs;
   fetchDebianPatch = recurseIntoAttrs (callPackages ../build-support/fetchdebianpatch/tests.nix { });
   fetchzip = recurseIntoAttrs (callPackages ../build-support/fetchzip/tests.nix { });
   fetchgit = recurseIntoAttrs (callPackages ../build-support/fetchgit/tests.nix { });
+  fetchFromBitbucket = recurseIntoAttrs (callPackages ../build-support/fetchbitbucket/tests.nix { });
   fetchFirefoxAddon = recurseIntoAttrs (
     callPackages ../build-support/fetchfirefoxaddon/tests.nix { }
   );
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 330e39efac2c..31d3df739075 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -701,7 +701,9 @@ with pkgs;
 
   fetchFromGitHub = callPackage ../build-support/fetchgithub { };
 
-  fetchFromBitbucket = callPackage ../build-support/fetchbitbucket { };
+  fetchFromBitbucket = callPackage ../build-support/fetchbitbucket { } // {
+    tests = pkgs.tests.fetchFromBitbucket;
+  };
 
   fetchFromSavannah = callPackage ../build-support/fetchsavannah { };
 
