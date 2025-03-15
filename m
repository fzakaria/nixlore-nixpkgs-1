From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/23] emacs.pkgs.brainfuck-mode: ignore comilation error
Date: Sat, 15 Mar 2025 15:01:33 +0000
Message-ID: <390155.patch.1fed2c2d79ef@nixpkgs.nixlore.dev>
In-Reply-To: <390155@nixpkgs.nixlore.dev>
References: <390155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390155/commits/1fed2c2d79ef964bed3969c6a052ec461f3a86a5
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nix-community.org/build/4121158
---
 .../editors/emacs/elisp-packages/melpa-packages.nix             | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index 8a3fee85f0a1..0c3db76ff1d8 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -852,6 +852,8 @@ let
           }
         );
 
+        brainfuck-mode = ignoreCompilationError super.brainfuck-mode; # elisp error
+
         bts = ignoreCompilationError super.bts; # elisp error
 
         bts-github = ignoreCompilationError super.bts-github; # elisp error
