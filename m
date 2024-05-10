From: "command_block" <mtf@ik.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fishPlugins.fifc: add required runtime dependencies
Date: Fri, 10 May 2024 10:06:50 +0000
Message-ID: <310552.patch.385e7d409378@nixpkgs.nixlore.dev>
In-Reply-To: <310552@nixpkgs.nixlore.dev>
References: <310552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310552/commits/385e7d409378216b67b77b9b01ba3a3d4d832e2d
X-GitHub-Login: Zh40Le1ZOOB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/fifc.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/shells/fish/plugins/fifc.nix b/pkgs/shells/fish/plugins/fifc.nix
index 0b287d39ba2f..a984c7b43c6b 100644
--- a/pkgs/shells/fish/plugins/fifc.nix
+++ b/pkgs/shells/fish/plugins/fifc.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  pkgs,
   buildFishPlugin,
   fetchFromGitHub,
 }:
@@ -14,6 +15,19 @@ buildFishPlugin rec {
     hash = "sha256-p5E4Mx6j8hcM1bDbeftikyhfHxQ+qPDanuM1wNqGm6E=";
   };
 
+  propagatedUserEnvPkgs = with pkgs; [
+    coreutils
+    file
+    findutils
+    fzf
+    gawk
+    gnused
+    less
+    man
+    pcre
+    procps
+  ];
+
   meta = with lib; {
     description = "Fzf powers on top of fish completion engine and allows customizable completion rules";
     homepage = "https://github.com/gazorby/fifc";
