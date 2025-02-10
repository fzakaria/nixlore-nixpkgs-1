From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vimPlugins.nvim-julia-autotest: fix updateScript
Date: Mon, 10 Feb 2025 23:20:18 +0000
Message-ID: <381017.patch.60c95f055683@nixpkgs.nixlore.dev>
In-Reply-To: <381017@nixpkgs.nixlore.dev>
References: <381017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381017/commits/60c95f0556831c5c8254f028f3a1978bf1d6d868
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/non-generated/nvim-julia-autotest/default.nix   | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/nvim-julia-autotest/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/nvim-julia-autotest/default.nix
index 2a0fc95ef84b..032705f8359b 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/nvim-julia-autotest/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/nvim-julia-autotest/default.nix
@@ -6,7 +6,7 @@
 }:
 vimUtils.buildVimPlugin {
   pname = "nvim-julia-autotest";
-  version = "unstable-2022-10-31";
+  version = "0-unstable-2022-10-31";
 
   src = fetchFromGitLab {
     owner = "usmcamp0811";
@@ -15,7 +15,9 @@ vimUtils.buildVimPlugin {
     hash = "sha256-IaNsbBe5q7PB9Q/N/Z9nEnP6jlkQ6+xlkC0TCFnJpkk=";
   };
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
 
   meta = {
     description = "Automatically run Julia tests when you save runtest.jl file";
