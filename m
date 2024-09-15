From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] emacsPackages.mu4e: stop setting wrong meta.mainProgram
Date: Sun, 15 Sep 2024 21:18:47 +0000
Message-ID: <342147.patch.859dde2eb5df@nixpkgs.nixlore.dev>
In-Reply-To: <342147@nixpkgs.nixlore.dev>
References: <342147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342147/commits/859dde2eb5df4308e5ffa04fbfdfa8a0e33bdc33
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/manual-packages/mu4e/package.nix       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/mu4e/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/mu4e/package.nix
index 8afe2b5dc86d..5fed9635536e 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/mu4e/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/mu4e/package.nix
@@ -24,7 +24,7 @@ elpaBuild {
 
   ignoreCompilationError = false;
 
-  meta = mu.meta // {
+  meta = removeAttrs mu.meta [ "mainProgram" ] // {
     description = "Full-featured e-mail client";
   };
 }
