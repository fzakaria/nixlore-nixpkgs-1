From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/23] emacs.pkgs.shampoo: ignore compilation error
Date: Sat, 15 Mar 2025 15:01:28 +0000
Message-ID: <390155.patch.d5a0f72ef0d9@nixpkgs.nixlore.dev>
In-Reply-To: <390155@nixpkgs.nixlore.dev>
References: <390155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390155/commits/d5a0f72ef0d94373bbced52d839f0d463392fccb
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nix-community.org/build/4136422
---
 .../editors/emacs/elisp-packages/melpa-packages.nix             | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index b132adef4855..9ba3e30ec349 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -1574,6 +1574,8 @@ let
 
         shadchen = ignoreCompilationError super.shadchen; # elisp error
 
+        shampoo = ignoreCompilationError super.shampoo; # elisp error
+
         # missing optional dependencies and one of them (mew) is not on any ELPA
         shimbun = ignoreCompilationError (
           addPackageRequires super.shimbun [
