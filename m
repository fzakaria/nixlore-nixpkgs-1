From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] factorPackages.buildFactorVocab: fix find directory typo
Date: Tue, 24 Jun 2025 06:44:08 +0000
Message-ID: <419465.patch.4910d5a8cc03@nixpkgs.nixlore.dev>
In-Reply-To: <419465@nixpkgs.nixlore.dev>
References: <419465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419465/commits/4910d5a8cc03027ea188c2691e9a9af03d82edfe
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0c84d34f95dbd0dd15eb47a93d2464a799f0cfb1)
---
 pkgs/development/compilers/factor-lang/mk-vocab.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/factor-lang/mk-vocab.nix b/pkgs/development/compilers/factor-lang/mk-vocab.nix
index 9d5925aa6de0..3d929498fbac 100644
--- a/pkgs/development/compilers/factor-lang/mk-vocab.nix
+++ b/pkgs/development/compilers/factor-lang/mk-vocab.nix
@@ -41,7 +41,7 @@ drvArgs:
             base=$(basename "${finalAttrs.vocabName}")
             root=''${fname%$base}
             root=''${root:-.}
-            find "$root" -mindepth 1 -maxdepth 1 -type -d \
+            find "$root" -mindepth 1 -maxdepth 1 -type d \
                 -not \( -name bin -or -name doc -or -name lib \) -exec \
                 cp -r -t "$out/lib/factor/${finalAttrs.vocabRoot}" {} \+
         else
