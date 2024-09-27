From: "Jeff Huffman" <tejing@tejing.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hred: 1.5.0 -> 1.5.1
Date: Fri, 27 Sep 2024 20:33:52 +0000
Message-ID: <344944.patch.c43385647547@nixpkgs.nixlore.dev>
In-Reply-To: <344944@nixpkgs.nixlore.dev>
References: <344944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344944/commits/c433856475476ef9f010222686a27443ecbd3735
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hr/hred/package.nix        | 33 +++++++++++++++++++++++++
 pkgs/development/tools/hred/default.nix | 33 -------------------------
 pkgs/top-level/all-packages.nix         |  2 --
 3 files changed, 33 insertions(+), 35 deletions(-)
 create mode 100644 pkgs/by-name/hr/hred/package.nix
 delete mode 100644 pkgs/development/tools/hred/default.nix

diff --git a/pkgs/by-name/hr/hred/package.nix b/pkgs/by-name/hr/hred/package.nix
new file mode 100644
index 000000000000..b7c77d3ecdda
--- /dev/null
+++ b/pkgs/by-name/hr/hred/package.nix
@@ -0,0 +1,33 @@
+{ lib, buildNpmPackage, fetchFromGitHub, runCommand, hred, jq }:
+
+buildNpmPackage rec {
+  pname = "hred";
+  version = "1.5.1";
+
+  src = fetchFromGitHub {
+    owner = "danburzo";
+    repo = "hred";
+    rev = "v${version}";
+    hash = "sha256-+0+WQRI8rdIMbPN0eBUdsWUMWDCxZhTRLiFo1WRd2xc=";
+  };
+
+  npmDepsHash = "sha256-kNNvSxZqN6cDZIG+lvqxgjAVCJUJrCvZThxrur5kozU=";
+
+  dontNpmBuild = true;
+
+  passthru.tests = {
+    simple = runCommand "${pname}-test" {} ''
+      set -e -o pipefail
+      echo '<i id="foo">bar</i>' | ${hred}/bin/hred 'i#foo { @id => id, @.textContent => text }' -c | ${jq}/bin/jq -c > $out
+      [ "$(cat $out)" = '{"id":"foo","text":"bar"}' ]
+    '';
+  };
+
+  meta = {
+    description = "Command-line tool to extract data from HTML";
+    mainProgram = "hred";
+    license = lib.licenses.mit;
+    homepage = "https://github.com/danburzo/hred";
+    maintainers = with lib.maintainers; [ tejing ];
+  };
+}
diff --git a/pkgs/development/tools/hred/default.nix b/pkgs/development/tools/hred/default.nix
deleted file mode 100644
index 8de5ec2a5f63..000000000000
--- a/pkgs/development/tools/hred/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ lib, buildNpmPackage, fetchFromGitHub, runCommand, hred, jq }:
-
-buildNpmPackage rec {
-  pname = "hred";
-  version = "1.5.0";
-
-  src = fetchFromGitHub {
-    owner = "danburzo";
-    repo = "hred";
-    rev = "v${version}";
-    hash = "sha256-rnobJG9Z1lXEeFm+c0f9OsbiTzxeP3+zut5LYpGzWfc=";
-  };
-
-  npmDepsHash = "sha256-POxlGWK0TJMwNWDpiK5+OXLGtAx4lFJO3imoe/h+7Sc=";
-
-  dontNpmBuild = true;
-
-  passthru.tests = {
-    simple = runCommand "${pname}-test" {} ''
-      set -e -o pipefail
-      echo '<i id="foo">bar</i>' | ${hred}/bin/hred 'i#foo { @id => id, @.textContent => text }' -c | ${jq}/bin/jq -c > $out
-      [ "$(cat $out)" = '{"id":"foo","text":"bar"}' ]
-    '';
-  };
-
-  meta = {
-    description = "Command-line tool to extract data from HTML";
-    mainProgram = "hred";
-    license = lib.licenses.mit;
-    homepage = "https://github.com/danburzo/hred";
-    maintainers = with lib.maintainers; [ tejing ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3d80d39bedd7..0452d599c36a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2417,8 +2417,6 @@ with pkgs;
 
   gut = callPackage ../applications/version-management/gut { };
 
-  hred = callPackage ../development/tools/hred { };
-
   hub = callPackage ../applications/version-management/hub { };
 
   hut = callPackage ../applications/version-management/hut { };
