From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] emacs.pkgs.color-theme-solarized: fix build
Date: Sat, 29 Mar 2025 10:37:15 +0000
Message-ID: <394260.patch.23984b23151c@nixpkgs.nixlore.dev>
In-Reply-To: <394260@nixpkgs.nixlore.dev>
References: <394260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394260/commits/23984b23151c4ed9035f2856180e5c465184f376
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual-packages/color-theme-solarized/package.nix          | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/color-theme-solarized/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/color-theme-solarized/package.nix
index e544c4cca18b..0d3903fb81f9 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/color-theme-solarized/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/color-theme-solarized/package.nix
@@ -6,6 +6,7 @@
 
 melpaBuild {
   pname = "color-theme-solarized";
+  ename = "solarized-theme";
   version = "0-unstable-2023-02-09";
 
   src = fetchFromGitHub {
@@ -15,6 +16,8 @@ melpaBuild {
     hash = "sha256-7E8r56dzfD06tsQEnqU5mWSbwz9x9QPbzken2J/fhlg=";
   };
 
+  files = ''(:defaults (:exclude "color-theme-solarized-pkg.el"))'';
+
   # https://github.com/NixOS/nixpkgs/issues/335408
   ignoreCompilationError = true;
 
