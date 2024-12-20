From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] vimPlugins.vim-wakatime: fix replace
Date: Fri, 20 Dec 2024 18:47:49 +0000
Message-ID: <366898.patch.2e1fcd24f900@nixpkgs.nixlore.dev>
In-Reply-To: <366898@nixpkgs.nixlore.dev>
References: <366898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366898/commits/2e1fcd24f900f842ae5fae5727a59204b9a5b533
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed in
https://github.com/wakatime/vim-wakatime/commit/413e9c4e44baaeb60beded33e26c37d9d22130b0
but we missed because we weren't using replace fail.
---
 pkgs/applications/editors/vim/plugins/overrides.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index a166c7e2cecb..f593a72f87d6 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -3366,8 +3366,8 @@ in
       substituteInPlace plugin/wakatime.vim \
         --replace-fail 'autocmd BufEnter,VimEnter' \
                        'autocmd VimEnter' \
-        --replace-fail 'autocmd CursorMoved,CursorMovedI' \
-                       'autocmd CursorMoved,CursorMovedI,BufEnter'
+        --replace-fail 'autocmd CursorHold,CursorHoldI' \
+                       'autocmd CursorHold,CursorHoldI,BufEnter'
     '';
   };
 
