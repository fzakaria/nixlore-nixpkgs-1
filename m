From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] emacsPackages.osx-dictionary: remove unneeded dontUnpack
Date: Wed, 14 Aug 2024 18:52:10 +0000
Message-ID: <334692.patch.9f592a282939@nixpkgs.nixlore.dev>
In-Reply-To: <334692@nixpkgs.nixlore.dev>
References: <334692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334692/commits/9f592a2829394095421491b5127af0a681642342
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default value is false.
---
 .../applications/editors/emacs/elisp-packages/melpa-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index ec73ddb29d50..999f16b4ad0c 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -717,7 +717,6 @@ let
             buildInputs =
               old.buildInputs ++
               (with pkgs.darwin.apple_sdk.frameworks; [CoreServices Foundation]);
-            dontUnpack = false;
             buildPhase = (old.buildPhase or "") + ''
               cd source
               $CXX -O3 -framework CoreServices -framework Foundation osx-dictionary.m -o osx-dictionary-cli
