From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] emacsPackages.tsc: stop setting ignoreCompilationError
Date: Mon, 23 Sep 2024 09:46:09 +0000
Message-ID: <343925.patch.35ff4b6a6491@nixpkgs.nixlore.dev>
In-Reply-To: <343925@nixpkgs.nixlore.dev>
References: <343925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343925/commits/35ff4b6a6491017fe84da69d99594392fac0477b
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It defaults to false now.
---
 .../emacs/elisp-packages/manual-packages/tsc/package.nix        | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/tsc/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/tsc/package.nix
index cb020bc7efaf..bf23d0caf9df 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/tsc/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/tsc/package.nix
@@ -42,8 +42,6 @@ in melpaBuild {
 
   files = ''("core/*.el" "${tsc-dyn}/lib/*")'';
 
-  ignoreCompilationError = false;
-
   passthru = {
     inherit tsc-dyn;
     updateScript = nix-update-script { attrPath = "emacsPackages.tsc.tsc-dyn"; };
