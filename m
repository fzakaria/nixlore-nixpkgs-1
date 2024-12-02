From: "Louis Orleans" <louis@orleans.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] fishPlugins.editor-updater: init 1.0.0
Date: Mon, 02 Dec 2024 19:20:38 +0000
Message-ID: <361183.patch.dc2c4a939f00@nixpkgs.nixlore.dev>
In-Reply-To: <361183@nixpkgs.nixlore.dev>
References: <361183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361183/commits/dc2c4a939f00423e54860f3d9e94d8283ff4f1f2
X-GitHub-Login: dudeofawesome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/default.nix        |  2 ++
 pkgs/shells/fish/plugins/editor-updater.nix | 29 +++++++++++++++++++++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/shells/fish/plugins/editor-updater.nix

diff --git a/pkgs/shells/fish/plugins/default.nix b/pkgs/shells/fish/plugins/default.nix
index d3a4a3661c16..18fc23fc8077 100644
--- a/pkgs/shells/fish/plugins/default.nix
+++ b/pkgs/shells/fish/plugins/default.nix
@@ -19,6 +19,8 @@ lib.makeScope newScope (self: with self; {
 
   done = callPackage ./done.nix { };
 
+  editor-updater = callPackage ./editor-updater.nix { };
+
   fifc = callPackage ./fifc.nix { };
 
   fish-bd = callPackage ./fish-bd.nix { };
diff --git a/pkgs/shells/fish/plugins/editor-updater.nix b/pkgs/shells/fish/plugins/editor-updater.nix
new file mode 100644
index 000000000000..699ef97a6d35
--- /dev/null
+++ b/pkgs/shells/fish/plugins/editor-updater.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+  gitUpdater,
+}:
+
+buildFishPlugin rec {
+  pname = "editor-updater";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "dudeofawesome";
+    repo = "fish-plugin-${pname}";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-cS95OGrq0u9/VS19wTpzx/d8nMZqzxZt7Lzj0M/9Yp0=";
+  };
+
+  meta = {
+    description = "Fish shell plugin to set EDITOR in an IDE's integrated terminal";
+    homepage = "https://github.com/${src.owner}/${src.repo}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ dudeofawesome ];
+  };
+
+  passthru = {
+    updateScript = gitUpdater { rev-prefix = "v"; };
+  };
+}
