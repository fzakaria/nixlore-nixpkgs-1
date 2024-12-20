From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] vimPlugins.vim-xkbswitch: remove unused patch
Date: Fri, 20 Dec 2024 18:47:50 +0000
Message-ID: <366898.patch.d8adc1e79a88@nixpkgs.nixlore.dev>
In-Reply-To: <366898@nixpkgs.nixlore.dev>
References: <366898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366898/commits/d8adc1e79a885abb4543eda789a3d3ec8283f701
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed to locate library in
https://github.com/lyokha/vim-xkbswitch/commit/4aa9050c58b0b96a7bd28accd15d93fc410af725
instead of hardcoded.
---
 pkgs/applications/editors/vim/plugins/overrides.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index f593a72f87d6..624c0df23e50 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -3376,10 +3376,6 @@ in
   };
 
   vim-xkbswitch = super.vim-xkbswitch.overrideAttrs {
-    patchPhase = ''
-      substituteInPlace plugin/xkbswitch.vim \
-        --replace-fail /usr/local/lib/libxkbswitch.so ${xkb-switch}/lib/libxkbswitch.so
-    '';
     buildInputs = [ xkb-switch ];
   };
 
