From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] factorPackages.buildFactorVocab: fix find directory typo
Date: Mon, 23 Jun 2025 16:39:23 +0000
Message-ID: <419320.patch.0c84d34f95db@nixpkgs.nixlore.dev>
In-Reply-To: <419320@nixpkgs.nixlore.dev>
References: <419320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419320/commits/0c84d34f95dbd0dd15eb47a93d2464a799f0cfb1
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
