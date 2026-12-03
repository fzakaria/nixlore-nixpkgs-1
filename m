From: =?utf-8?q?=C3=89douard_Lopez?= <contact@edouard-lopez.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fishPlugins.fishtape_4: init at 4.1.1
Date: Thu, 03 Dec 2026 10:47:31 +0000
Message-ID: <597024.patch.0d9bb281fd21@nixpkgs.nixlore.dev>
In-Reply-To: <597024@nixpkgs.nixlore.dev>
References: <597024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597024/commits/0d9bb281fd212d54d3506d5c2ef3baffafd53a68
X-GitHub-Login: edouard-lopez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Compare 4.1.1 to 3.0.1 https://github.com/jorgebucaran/fishtape/compare/3.0.1...4.1.1
* Release notes for 4.0.0
https://github.com/jorgebucaran/fishtape/releases/tag/4.0.0
---
 pkgs/shells/fish/plugins/default.nix    |  5 +++--
 pkgs/shells/fish/plugins/fishtape_4.nix | 30 +++++++++++++++++++++++++
 2 files changed, 33 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/shells/fish/plugins/fishtape_4.nix

diff --git a/pkgs/shells/fish/plugins/default.nix b/pkgs/shells/fish/plugins/default.nix
index cc62f7e0adff..ae013354a68c 100644
--- a/pkgs/shells/fish/plugins/default.nix
+++ b/pkgs/shells/fish/plugins/default.nix
@@ -40,10 +40,11 @@ lib.makeScope newScope (
 
     fish-bd = callPackage ./fish-bd.nix { };
 
-    # Fishtape 2.x and 3.x aren't compatible,
-    # but both versions are used in the tests of different other plugins.
+    # Fishtape 2.x, 3.x and 4.x aren't compatible,
+    # but each version is used in the tests of different other plugins.
     fishtape = callPackage ./fishtape.nix { };
     fishtape_3 = callPackage ./fishtape_3.nix { };
+    fishtape_4 = callPackage ./fishtape_4.nix { };
 
     fish-you-should-use = callPackage ./fish-you-should-use.nix { };
 
diff --git a/pkgs/shells/fish/plugins/fishtape_4.nix b/pkgs/shells/fish/plugins/fishtape_4.nix
new file mode 100644
index 000000000000..6af6552f269d
--- /dev/null
+++ b/pkgs/shells/fish/plugins/fishtape_4.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+buildFishPlugin (finalAttrs: {
+  pname = "fishtape";
+  version = "4.1.1";
+
+  src = fetchFromGitHub {
+    owner = "jorgebucaran";
+    repo = "fishtape";
+    tag = finalAttrs.version;
+    hash = "sha256-kkbAUDPC+PfqzzgLUEwazK70lBjda8XCh22WSg8Ip+Q=";
+  };
+
+  checkFunctionDirs = [ "./functions" ]; # fishtape is introspective
+  checkPhase = ''
+    fishtape tests/*.fish
+  '';
+
+  meta = {
+    description = "100% pure-Fish test runner";
+    homepage = "https://github.com/jorgebucaran/fishtape";
+    license = lib.licenses.mit;
+    changelog = "https://github.com/jorgebucaran/fishtape/releases/tag/${finalAttrs.src.tag}";
+    maintainers = with lib.maintainers; [ edouard-lopez ];
+
+  };
+})
