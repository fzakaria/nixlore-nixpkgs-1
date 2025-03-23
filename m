From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] vimPlugins.bitbake-vim: migrate to new repo and move
Date: Sun, 23 Mar 2025 18:24:50 +0000
Message-ID: <392471.patch.06422e6363c2@nixpkgs.nixlore.dev>
In-Reply-To: <392471@nixpkgs.nixlore.dev>
References: <392471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392471/commits/06422e6363c21dd5cf37edf273aab10af6f5f41f
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move to actively maintained repo and move to non-generated since plugin
updater can't handle sub directories.
---
 .../non-generated/bitbake-vim/default.nix     | 22 +++++++++++++++++++
 .../editors/vim/plugins/overrides.nix         | 13 -----------
 2 files changed, 22 insertions(+), 13 deletions(-)
 create mode 100644 pkgs/applications/editors/vim/plugins/non-generated/bitbake-vim/default.nix

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/bitbake-vim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/bitbake-vim/default.nix
new file mode 100644
index 000000000000..f9691b378df8
--- /dev/null
+++ b/pkgs/applications/editors/vim/plugins/non-generated/bitbake-vim/default.nix
@@ -0,0 +1,22 @@
+{
+  vimUtils,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+vimUtils.buildVimPlugin {
+  pname = "bitbake-vim";
+  version = "2025-03-24";
+
+  src = fetchFromGitHub {
+    owner = "openembedded";
+    repo = "bitbake";
+    rev = "8cc976e2792fdde3900729f3b09dd18ab640b5e8";
+    sha256 = "12k48zhd9bh3b8xjpang2xj14nhyla2p55r1is3m25wkqys10p9c";
+  };
+
+  sourceRoot = "source/contrib/vim";
+
+  meta.homepage = "https://github.com/openembedded/bitbake/";
+
+  passthru.updateScript = nix-update-script { };
+}
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 3828f15ababd..4c4790a6c249 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -277,19 +277,6 @@ in
     ];
   };
 
-  # The GitHub repository returns 404, which breaks the update script
-  bitbake-vim = buildVimPlugin {
-    pname = "bitbake.vim";
-    version = "2021-02-06";
-    src = fetchFromGitHub {
-      owner = "sblumentritt";
-      repo = "bitbake.vim";
-      rev = "faddca1e8768b10c80ee85221fb51a560df5ba45";
-      sha256 = "1hfly2vxhhvjdiwgfz58hr3523kf9z71i78vk168n3kdqp5vkwrp";
-    };
-    meta.homepage = "https://github.com/sblumentritt/bitbake.vim/";
-  };
-
   blink-cmp-copilot = super.blink-cmp-copilot.overrideAttrs {
     dependencies = [ self.copilot-lua ];
   };
