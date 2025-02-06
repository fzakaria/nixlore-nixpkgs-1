From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.lsp-bridge: fix eval
Date: Thu, 06 Feb 2025 21:10:05 +0000
Message-ID: <379910.patch.cf3dde1880dd@nixpkgs.nixlore.dev>
In-Reply-To: <379910@nixpkgs.nixlore.dev>
References: <379910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379910/commits/cf3dde1880dd7b3aea0ddee27337e497ce353ba5
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Duplicate definition of nativeCheckInputs broke eval.
---
 .../elisp-packages/manual-packages/lsp-bridge/default.nix      | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix
index bbd643c531c1..13d04b7b5a23 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix
@@ -66,9 +66,6 @@ melpaBuild {
     go
     gopls
     python
-  ];
-
-  nativeCheckInputs = [
     writableTmpDirAsHomeHook
   ];
 
