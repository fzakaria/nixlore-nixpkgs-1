From: =?utf-8?q?Th=C3=A9o_Bori?= <theo1.bori@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fishPlugins.bang-bang: init at 0-unstable-2023-07-23
Date: Mon, 23 Dec 2024 18:47:51 +0000
Message-ID: <367721.patch.d2fb8e7ed2c4@nixpkgs.nixlore.dev>
In-Reply-To: <367721@nixpkgs.nixlore.dev>
References: <367721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367721/commits/d2fb8e7ed2c4c8405f5e00f1baf696c7954ccc72
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 75d6e7b2428880e40987073674060376f9431db7)
---
 pkgs/shells/fish/plugins/bang-bang.nix | 23 +++++++++++++++++++++++
 pkgs/shells/fish/plugins/default.nix   |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/shells/fish/plugins/bang-bang.nix

diff --git a/pkgs/shells/fish/plugins/bang-bang.nix b/pkgs/shells/fish/plugins/bang-bang.nix
new file mode 100644
index 000000000000..942316d0cbc4
--- /dev/null
+++ b/pkgs/shells/fish/plugins/bang-bang.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+buildFishPlugin {
+  pname = "bang-bang";
+  version = "0-unstable-2023-07-23";
+
+  src = fetchFromGitHub {
+    owner = "oh-my-fish";
+    repo = "plugin-bang-bang";
+    rev = "ec991b80ba7d4dda7a962167b036efc5c2d79419";
+    hash = "sha256-oPPCtFN2DPuM//c48SXb4TrFRjJtccg0YPXcAo0Lxq0=";
+  };
+
+  meta = {
+    description = "Bash style history substitution for Oh My Fish";
+    homepage = "https://github.com/oh-my-fish/plugin-bang-bang";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ theobori ];
+  };
+}
diff --git a/pkgs/shells/fish/plugins/default.nix b/pkgs/shells/fish/plugins/default.nix
index 8967e9380d0b..d37e1d507eeb 100644
--- a/pkgs/shells/fish/plugins/default.nix
+++ b/pkgs/shells/fish/plugins/default.nix
@@ -5,6 +5,8 @@ lib.makeScope newScope (self: with self; {
 
   autopair = callPackage ./autopair.nix { };
 
+  bang-bang = callPackage ./bang-bang.nix { };
+
   bobthefish = callPackage ./bobthefish.nix { };
 
   bobthefisher = callPackage ./bobthefisher.nix { };
