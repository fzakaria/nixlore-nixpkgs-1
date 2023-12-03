From: "Arthur Noel" <arthur@ischium.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvim: only wrap rc if not empty
Date: Sun, 03 Dec 2023 19:04:24 +0000
Message-ID: <271907.patch.e4dd49a6c885@nixpkgs.nixlore.dev>
In-Reply-To: <271907@nixpkgs.nixlore.dev>
References: <271907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271907/commits/e4dd49a6c8857d6a518e6e45e8fb53866b4b2b6b
X-GitHub-Login: kingarrrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/utils.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
index 865c52193281..8d26a7b20526 100644
--- a/pkgs/applications/editors/neovim/utils.nix
+++ b/pkgs/applications/editors/neovim/utils.nix
@@ -161,7 +161,7 @@ let
     in
     wrapNeovimUnstable neovim (res // {
       wrapperArgs = lib.escapeShellArgs res.wrapperArgs + " " + extraMakeWrapperArgs;
-      wrapRc = (configure != {});
+      wrapRc = res.customRC != "";
   });
 
   /* Generate vim.g.<LANG>_host_prog lua rc to setup host providers
