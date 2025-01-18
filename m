From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fishPlugins.getopts: init at 1.0.0
Date: Sat, 18 Jan 2025 19:49:25 +0000
Message-ID: <374877.patch.4cbc98b48ddb@nixpkgs.nixlore.dev>
In-Reply-To: <374877@nixpkgs.nixlore.dev>
References: <374877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374877/commits/4cbc98b48ddb0a23cde50c02fa4d465b56fb70a2
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/default.nix |  2 ++
 pkgs/shells/fish/plugins/getopts.nix | 24 ++++++++++++++++++++++++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/shells/fish/plugins/getopts.nix

diff --git a/pkgs/shells/fish/plugins/default.nix b/pkgs/shells/fish/plugins/default.nix
index e6256b4e3f2c..33671607a0d0 100644
--- a/pkgs/shells/fish/plugins/default.nix
+++ b/pkgs/shells/fish/plugins/default.nix
@@ -40,6 +40,8 @@ lib.makeScope newScope (self: with self; {
 
   fzf-fish = callPackage ./fzf-fish.nix { };
 
+  getopts = callPackage ./getopts.nix { };
+
   github-copilot-cli-fish = callPackage ./github-copilot-cli-fish.nix { };
 
   git-abbr = callPackage ./git-abbr.nix { };
diff --git a/pkgs/shells/fish/plugins/getopts.nix b/pkgs/shells/fish/plugins/getopts.nix
new file mode 100644
index 000000000000..2cb0effd640b
--- /dev/null
+++ b/pkgs/shells/fish/plugins/getopts.nix
@@ -0,0 +1,24 @@
+{
+  buildFishPlugin,
+  lib,
+  fetchFromGitHub,
+}:
+buildFishPlugin {
+  pname = "getopts";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "jorgebucaran";
+    repo = "getopts.fish";
+    rev = "4b74206725c3e11d739675dc2bb84c77d893e901";
+    sha256 = "sha256-9hRFBmjrCgIUNHuOJZvOufyLsfreJfkeS6XDcCPesvw=";
+  };
+
+  meta = {
+    description = "Parse CLI options in fish";
+    homepage = "https://github.com/jorgebucaran/getopts.fish";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ llakala ];
+    platforms = lib.platforms.all;
+  };
+}
