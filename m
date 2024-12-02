From: "Louis Orleans" <louis@orleans.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] fishPlugins.node-version: init at 0.1.0
Date: Mon, 02 Dec 2024 19:20:40 +0000
Message-ID: <361183.patch.324f7d8db98f@nixpkgs.nixlore.dev>
In-Reply-To: <361183@nixpkgs.nixlore.dev>
References: <361183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361183/commits/324f7d8db98fb9ee996a86842147d980c924fe8e
X-GitHub-Login: dudeofawesome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/default.nix      |  2 ++
 pkgs/shells/fish/plugins/node-version.nix | 35 +++++++++++++++++++++++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/shells/fish/plugins/node-version.nix

diff --git a/pkgs/shells/fish/plugins/default.nix b/pkgs/shells/fish/plugins/default.nix
index 36c77231f990..3b6d7673b006 100644
--- a/pkgs/shells/fish/plugins/default.nix
+++ b/pkgs/shells/fish/plugins/default.nix
@@ -54,6 +54,8 @@ lib.makeScope newScope (self: with self; {
 
   node-binpath = callPackage ./node-binpath.nix { };
 
+  node-version = callPackage ./node-version.nix { };
+
   pisces = callPackage ./pisces.nix { };
 
   plugin-git = callPackage ./plugin-git.nix { };
diff --git a/pkgs/shells/fish/plugins/node-version.nix b/pkgs/shells/fish/plugins/node-version.nix
new file mode 100644
index 000000000000..6d19bc6d2512
--- /dev/null
+++ b/pkgs/shells/fish/plugins/node-version.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+  gitUpdater,
+  fishtape_3,
+}:
+
+buildFishPlugin rec {
+  pname = "node-version";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "dudeofawesome";
+    repo = "fish-plugin-${pname}";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-WD7Kgn2WIg4jBIvN/nFGx5Qeo2JkL2o74e4+HJKi8y8=";
+  };
+
+  meta = {
+    inherit (src.meta) homepage;
+    description = "Change Node versions based on a Node Version File";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ dudeofawesome ];
+  };
+
+  passthru = {
+    updateScript = gitUpdater { rev-prefix = "v"; };
+  };
+
+  checkPlugins = [ fishtape_3 ];
+  checkPhase = ''
+    fishtape test/*.test.fish
+  '';
+}
