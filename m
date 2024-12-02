From: "Louis Orleans" <louis@orleans.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] fishPlugins.osx: init unversioned
Date: Mon, 02 Dec 2024 19:20:42 +0000
Message-ID: <361183.patch.61fdf54fb200@nixpkgs.nixlore.dev>
In-Reply-To: <361183@nixpkgs.nixlore.dev>
References: <361183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361183/commits/61fdf54fb200935e8d81c17e58ec8a2487b1e538
X-GitHub-Login: dudeofawesome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/default.nix |  2 ++
 pkgs/shells/fish/plugins/osx.nix     | 29 ++++++++++++++++++++++++++++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/shells/fish/plugins/osx.nix

diff --git a/pkgs/shells/fish/plugins/default.nix b/pkgs/shells/fish/plugins/default.nix
index f47ef44c29da..e592269b9e73 100644
--- a/pkgs/shells/fish/plugins/default.nix
+++ b/pkgs/shells/fish/plugins/default.nix
@@ -58,6 +58,8 @@ lib.makeScope newScope (self: with self; {
 
   nvm = callPackage ./nvm.nix { };
 
+  osx = callPackage ./osx.nix { };
+
   pisces = callPackage ./pisces.nix { };
 
   plugin-git = callPackage ./plugin-git.nix { };
diff --git a/pkgs/shells/fish/plugins/osx.nix b/pkgs/shells/fish/plugins/osx.nix
new file mode 100644
index 000000000000..c36f2abbf4b6
--- /dev/null
+++ b/pkgs/shells/fish/plugins/osx.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+  unstableGitUpdater,
+}:
+
+buildFishPlugin rec {
+  pname = "osx";
+  version = "0-unstable-2019-01-14";
+
+  src = fetchFromGitHub {
+    owner = "oh-my-fish";
+    repo = "plugin-${pname}";
+    rev = "27039b251201ec2e70d8e8052cbc59fa0ac3b3cd";
+    hash = "sha256-jSUIk3ewM6QnfoAtp16l96N1TlX6vR0d99dvEH53Xgw=";
+  };
+
+  meta = {
+    inherit (src.meta) homepage;
+    description = "Integration with macOS Finder, iTunes, and more";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dudeofawesome ];
+  };
+
+  passthru = {
+    updateScript = unstableGitUpdater { };
+  };
+}
