From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.gitlab-vim: proper 0.1.1 update
Date: Mon, 10 Feb 2025 19:22:37 +0000
Message-ID: <380976.patch.c4708ef17b06@nixpkgs.nixlore.dev>
In-Reply-To: <380976@nixpkgs.nixlore.dev>
References: <380976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380976/commits/c4708ef17b060378641ceb95c58ed9f7ce7bbfdb
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/non-generated/gitlab-vim/default.nix     | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/gitlab-vim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/gitlab-vim/default.nix
index 58eb2a7fabff..824190179389 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/gitlab-vim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/gitlab-vim/default.nix
@@ -4,15 +4,18 @@
   fetchFromGitLab,
   nix-update-script,
 }:
+let
+  version = "0.1.1";
+in
 vimUtils.buildVimPlugin {
   pname = "gitlab.vim";
-  version = "0.1.1";
+  inherit version;
 
   src = fetchFromGitLab {
     owner = "gitlab-org/editor-extensions";
     repo = "gitlab.vim";
-    rev = "62a60341df24ccecb73bc9ae34a198674bb12faf";
-    hash = "sha256-9G5H3MUdE++hR7p8nsoxK5kuA84k8oJBMvOa01PZrsA=";
+    rev = "v${version}";
+    hash = "sha256-W/FV+i/QJYX6A8uyxAQN4ov1kMd9UFCghFmSQp1kbnM=";
   };
 
   passthru.updateScript = nix-update-script { };
