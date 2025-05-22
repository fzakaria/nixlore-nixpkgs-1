From: "stefan" <stefan@s00.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/foot: ensure `add-zsh-hook` builtin is loaded
Date: Thu, 22 May 2025 03:19:42 +0000
Message-ID: <409627.patch.3d982f6aeaf3@nixpkgs.nixlore.dev>
In-Reply-To: <409627@nixpkgs.nixlore.dev>
References: <409627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409627/commits/3d982f6aeaf355a11688f63a8bb1eb60d3f73728
X-GitHub-Login: sweiglbosker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The old zsh integration failed in cases where `add-zsh-hook` wasn't already loaded (see #409624).
---
 nixos/modules/programs/foot/zshrc | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/programs/foot/zshrc b/nixos/modules/programs/foot/zshrc
index a1d652a80ca4..3978b4093a3d 100644
--- a/nixos/modules/programs/foot/zshrc
+++ b/nixos/modules/programs/foot/zshrc
@@ -8,6 +8,7 @@ function osc7-pwd() {
 function chpwd-osc7-pwd() {
     (( ZSH_SUBSHELL )) || osc7-pwd
 }
+autoload -Uz add-zsh-hook
 add-zsh-hook -Uz chpwd chpwd-osc7-pwd
 
 precmd() {
