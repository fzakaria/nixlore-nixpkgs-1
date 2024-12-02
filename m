From: "Louis Orleans" <louis@orleans.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] fishPlugins.shell-integrations: init at 1.0.2
Date: Mon, 02 Dec 2024 19:20:43 +0000
Message-ID: <361183.patch.eb7158b2f9cf@nixpkgs.nixlore.dev>
In-Reply-To: <361183@nixpkgs.nixlore.dev>
References: <361183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361183/commits/eb7158b2f9cf6682726acbd0f2a1ed8f3fd771c2
X-GitHub-Login: dudeofawesome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/default.nix          |  2 ++
 .../fish/plugins/shell-integrations.nix       | 29 +++++++++++++++++++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/shells/fish/plugins/shell-integrations.nix

diff --git a/pkgs/shells/fish/plugins/default.nix b/pkgs/shells/fish/plugins/default.nix
index e592269b9e73..f5fc7415f70f 100644
--- a/pkgs/shells/fish/plugins/default.nix
+++ b/pkgs/shells/fish/plugins/default.nix
@@ -72,6 +72,8 @@ lib.makeScope newScope (self: with self; {
 
   sdkman-for-fish = callPackage ./sdkman-for-fish.nix { };
 
+  shell-integrations = callPackage ./shell-integrations.nix { };
+
   spark = callPackage ./spark.nix { };
 
   sponge = callPackage ./sponge.nix { };
diff --git a/pkgs/shells/fish/plugins/shell-integrations.nix b/pkgs/shells/fish/plugins/shell-integrations.nix
new file mode 100644
index 000000000000..7c5d6484eef9
--- /dev/null
+++ b/pkgs/shells/fish/plugins/shell-integrations.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+  gitUpdater,
+}:
+
+buildFishPlugin rec {
+  pname = "shell-integrations";
+  version = "1.0.2";
+
+  src = fetchFromGitHub {
+    owner = "dudeofawesome";
+    repo = "fish-plugin-${pname}";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-fvtimmdxFDA+MQkZODMMQTnH7ICVHtsofPSk0fl7nm0=";
+  };
+
+  meta = {
+    inherit (src.meta) homepage;
+    description = "Loads a number of shell integrations when available";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ dudeofawesome ];
+  };
+
+  passthru = {
+    updateScript = gitUpdater { rev-prefix = "v"; };
+  };
+}
