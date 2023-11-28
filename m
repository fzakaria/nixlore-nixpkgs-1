From: "David Morgan" <djm_uk@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh-fzf-tab: Fix build on darwin
Date: Tue, 28 Nov 2023 12:39:44 +0000
Message-ID: <270631.patch.c7e471f35d7d@nixpkgs.nixlore.dev>
In-Reply-To: <270631@nixpkgs.nixlore.dev>
References: <270631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270631/commits/c7e471f35d7dfbb7a8bb4043b579289565378b6b
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/zsh/zsh-fzf-tab/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/shells/zsh/zsh-fzf-tab/default.nix b/pkgs/shells/zsh/zsh-fzf-tab/default.nix
index d84dc2233562..dca3c01ea299 100644
--- a/pkgs/shells/zsh/zsh-fzf-tab/default.nix
+++ b/pkgs/shells/zsh/zsh-fzf-tab/default.nix
@@ -33,6 +33,7 @@ in stdenv.mkDerivation rec {
      cp -r lib ${INSTALL_PATH}/lib
      install -D fzf-tab.zsh ${INSTALL_PATH}/fzf-tab.zsh
      install -D fzf-tab.plugin.zsh ${INSTALL_PATH}/fzf-tab.plugin.zsh
+  '' + lib.optionalString (!stdenv.isDarwin) ''
      install -D modules/Src/aloxaf/fzftab.so ${INSTALL_PATH}/modules/Src/aloxaf/fzftab.so
   '';
 
