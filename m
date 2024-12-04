From: "stanleyj-edsn" <stanley.jaddoe@edsn.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/exwm: rename emacsWithPackages
Date: Wed, 04 Dec 2024 09:43:01 +0000
Message-ID: <361714.patch.0f64286316d4@nixpkgs.nixlore.dev>
In-Reply-To: <361714@nixpkgs.nixlore.dev>
References: <361714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361714/commits/0f64286316d4cf0edd7ac84c89c7d778f6d918cd
X-GitHub-Login: stanleyj-edsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix error: 'emacsWithPackages' has been renamed to/replaced by 'emacs.pkgs.withPackages'

Fix: #361706
---
 nixos/modules/services/x11/window-managers/exwm.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/window-managers/exwm.nix b/nixos/modules/services/x11/window-managers/exwm.nix
index 406b6be5b92c..923a554b2d96 100644
--- a/nixos/modules/services/x11/window-managers/exwm.nix
+++ b/nixos/modules/services/x11/window-managers/exwm.nix
@@ -12,7 +12,8 @@ let
     ''}
   '';
   packages = epkgs: cfg.extraPackages epkgs ++ [ epkgs.exwm ];
-  exwm-emacs = pkgs.emacsWithPackages packages;
+  exwm-emacs = pkgs.emacs.pkgs.withPackages packages;
+
 in
 
 {
