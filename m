From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/23] emacs.pkgs.keystore-mode: ignore comilation error
Date: Sat, 15 Mar 2025 15:01:36 +0000
Message-ID: <390155.patch.40415d7d32cd@nixpkgs.nixlore.dev>
In-Reply-To: <390155@nixpkgs.nixlore.dev>
References: <390155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390155/commits/40415d7d32cd79cab70f5142f115b7c387d576db
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nix-community.org/build/4177463
---
 .../editors/emacs/elisp-packages/melpa-packages.nix             | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index 5a3f84fb50fe..3819435be1df 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -1317,6 +1317,8 @@ let
           }
         );
 
+        keystore-mode = ignoreCompilationError super.keystore-mode; # elisp error
+
         kite = ignoreCompilationError super.kite; # elisp error
 
         # missing optional dependencies
