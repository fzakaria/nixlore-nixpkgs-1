From: "Pedro Alves" <pta2002@pta2002.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fishPlugins.nvm: init at 2.2.16
Date: Mon, 03 Feb 2025 11:16:18 +0000
Message-ID: <379076.patch.cd0e425baa24@nixpkgs.nixlore.dev>
In-Reply-To: <379076@nixpkgs.nixlore.dev>
References: <379076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379076/commits/cd0e425baa2439e576039ea900ada1e620084d78
X-GitHub-Login: pta2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/default.nix |  2 ++
 pkgs/shells/fish/plugins/nvm.nix     | 24 ++++++++++++++++++++++++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/shells/fish/plugins/nvm.nix

diff --git a/pkgs/shells/fish/plugins/default.nix b/pkgs/shells/fish/plugins/default.nix
index e6256b4e3f2c..b4932ae34859 100644
--- a/pkgs/shells/fish/plugins/default.nix
+++ b/pkgs/shells/fish/plugins/default.nix
@@ -52,6 +52,8 @@ lib.makeScope newScope (self: with self; {
 
   hydro = callPackage ./hydro.nix { };
 
+  nvm = callPackage ./nvm.nix { };
+
   pisces = callPackage ./pisces.nix { };
 
   plugin-git = callPackage ./plugin-git.nix { };
diff --git a/pkgs/shells/fish/plugins/nvm.nix b/pkgs/shells/fish/plugins/nvm.nix
new file mode 100644
index 000000000000..02be1d91fe94
--- /dev/null
+++ b/pkgs/shells/fish/plugins/nvm.nix
@@ -0,0 +1,24 @@
+{
+  buildFishPlugin,
+  fetchFromGitHub,
+  lib,
+}:
+buildFishPlugin rec {
+  pname = "nvm";
+  version = "2.2.16";
+  src = fetchFromGitHub {
+    owner = "jorgebucaran";
+    repo = "nvm.fish";
+    tag = version;
+    hash = "sha256-GTEkCm+OtxMS3zJI5gnFvvObkrpepq1349/LcEPQRDo=";
+  };
+
+  meta = {
+    description = "The Node.js version manager you'll adore, crafted just for Fish";
+    homepage = "https://github.com/jorgebucaran/nvm.fish";
+    changelog = "https://github.com/jorgebucaran/nvm.fish/releases/tag/${version}/CHANGELOG.md";
+    downloadPage = "https://github.com/jorgebucaran/nvm.fish/releases";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pta2002 ];
+  };
+}
