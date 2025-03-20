From: "Sam" <30577766+Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fishPlugins.macos: init at 7.0.0
Date: Thu, 20 Mar 2025 20:36:47 +0000
Message-ID: <391656.patch.dff803157e8f@nixpkgs.nixlore.dev>
In-Reply-To: <391656@nixpkgs.nixlore.dev>
References: <391656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391656/commits/dff803157e8f02447f2c873dafe80ba28a1abaac
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/default.nix |  2 ++
 pkgs/shells/fish/plugins/macos.nix   | 25 +++++++++++++++++++++++++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/shells/fish/plugins/macos.nix

diff --git a/pkgs/shells/fish/plugins/default.nix b/pkgs/shells/fish/plugins/default.nix
index 921618c4b007..43f7ec26d4c0 100644
--- a/pkgs/shells/fish/plugins/default.nix
+++ b/pkgs/shells/fish/plugins/default.nix
@@ -54,6 +54,8 @@ lib.makeScope newScope (self: with self; {
 
   hydro = callPackage ./hydro.nix { };
 
+  macos = callPackage ./macos.nix { };
+
   nvm = callPackage ./nvm.nix { };
 
   pisces = callPackage ./pisces.nix { };
diff --git a/pkgs/shells/fish/plugins/macos.nix b/pkgs/shells/fish/plugins/macos.nix
new file mode 100644
index 000000000000..5de963fea81b
--- /dev/null
+++ b/pkgs/shells/fish/plugins/macos.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+
+buildFishPlugin rec {
+  pname = "macos";
+  version = "7.0.0";
+
+  src = fetchFromGitHub {
+    owner = "halostatue";
+    repo = "fish-macos";
+    tag = "v${version}";
+    hash = "sha256-o5VBeoA62KRDcnJXdXzllF1FMaSLMW1rxhaRC4rzWrg=";
+  };
+
+  meta = {
+    description = "MacOS functions for Fish";
+    homepage = "https://github.com/halostatue/fish-macos";
+    changelog = "https://github.com/halostatue/fish-macos/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.samasaur ];
+  };
+}
