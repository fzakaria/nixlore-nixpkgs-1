From: "Ben Mayer" <info@leocodes.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Add override for typst-preview-nvim
Date: Sun, 03 Nov 2024 00:27:33 +0000
Message-ID: <353253.patch.00be4cf4e82c@nixpkgs.nixlore.dev>
In-Reply-To: <353253@nixpkgs.nixlore.dev>
References: <353253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353253/commits/00be4cf4e82c6aa00ff5e2c73754ebed1823e4e3
X-GitHub-Login: Libadoxon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 98a2eac494c3..48a50fdc4e4e 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -134,6 +134,9 @@
   # must be lua51Packages
   luajitPackages,
   aider-chat,
+  # typst-preview dependencies
+  tinymist,
+  websocat,
 }:
 self: super:
 let
@@ -2729,6 +2732,16 @@ in
         --replace "'zoxide_executable', 'zoxide'" "'zoxide_executable', '${zoxide}/bin/zoxide'"
     '';
   };
+
+  typst-preview-nvim = super.typst-preview-nvim.overrideAttrs {
+    postPatch = ''
+      substituteInPlace lua/typst-preview/config.lua \
+       --replace-fail "['tinymist'] = nil," "tinymist = '${lib.getExe tinymist}'," \
+       --replace-fail "['websocat'] = nil," "websocat = '${lib.getExe websocat}',"
+    '';
+
+    nvimRequireCheck = "typst-preview";
+  };
 }
 // (
   let
