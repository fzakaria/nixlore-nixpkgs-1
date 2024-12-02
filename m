From: "Louis Orleans" <louis@orleans.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] fishPlugins.node-binpath: init unversioned
Date: Mon, 02 Dec 2024 19:20:39 +0000
Message-ID: <361183.patch.3829fa99cc6e@nixpkgs.nixlore.dev>
In-Reply-To: <361183@nixpkgs.nixlore.dev>
References: <361183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361183/commits/3829fa99cc6eb1546a8508e03dc602c2b008ef06
X-GitHub-Login: dudeofawesome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/default.nix      |  2 ++
 pkgs/shells/fish/plugins/node-binpath.nix | 29 +++++++++++++++++++++++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/shells/fish/plugins/node-binpath.nix

diff --git a/pkgs/shells/fish/plugins/default.nix b/pkgs/shells/fish/plugins/default.nix
index 18fc23fc8077..36c77231f990 100644
--- a/pkgs/shells/fish/plugins/default.nix
+++ b/pkgs/shells/fish/plugins/default.nix
@@ -52,6 +52,8 @@ lib.makeScope newScope (self: with self; {
 
   hydro = callPackage ./hydro.nix { };
 
+  node-binpath = callPackage ./node-binpath.nix { };
+
   pisces = callPackage ./pisces.nix { };
 
   plugin-git = callPackage ./plugin-git.nix { };
diff --git a/pkgs/shells/fish/plugins/node-binpath.nix b/pkgs/shells/fish/plugins/node-binpath.nix
new file mode 100644
index 000000000000..a3eb1c6e9596
--- /dev/null
+++ b/pkgs/shells/fish/plugins/node-binpath.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+  unstableGitUpdater,
+}:
+
+buildFishPlugin rec {
+  pname = "node-binpath";
+  version = "0-unstable-2023-08-23";
+
+  src = fetchFromGitHub {
+    owner = "oh-my-fish";
+    repo = "plugin-${pname}";
+    rev = "70ecbe7be606b1b26bfd1a11e074bc92fe65550c";
+    hash = "sha256-Hkm9dhTC9lf2sviTIEBa56nayHgNVg8NOIvYg6EslH0=";
+  };
+
+  meta = {
+    inherit (src.meta) homepage;
+    description = "Automatically add node_modules binaries to PATH";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dudeofawesome ];
+  };
+
+  passthru = {
+    updateScript = unstableGitUpdater { };
+  };
+}
