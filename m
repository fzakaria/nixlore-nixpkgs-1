From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emacsPackages.consult-gh-embark: ignore compilation errors
Date: Thu, 16 Jan 2025 08:29:28 +0000
Message-ID: <374247.patch.ae5d337db321@nixpkgs.nixlore.dev>
In-Reply-To: <374247@nixpkgs.nixlore.dev>
References: <374247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374247/commits/ae5d337db3211c06c32dd599e529d7d68c792f0d
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/285261090
---
 .../editors/emacs/elisp-packages/melpa-packages.nix            | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index 46d750728f1f..6375059ddef7 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -963,6 +963,9 @@ let
           })
         );
 
+        # needs network during compilation
+        consult-gh-embark = ignoreCompilationError super.consult-gh-embark;
+
         # needs network during compilation
         consult-gh-forge = ignoreCompilationError (buildWithGit super.consult-gh-forge);
 
