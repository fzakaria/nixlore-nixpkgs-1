From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.mu4e: patch in mu binary
Date: Fri, 21 Mar 2025 09:43:20 +0000
Message-ID: <391791.patch.f6fbd9f9c3f0@nixpkgs.nixlore.dev>
In-Reply-To: <391791@nixpkgs.nixlore.dev>
References: <391791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391791/commits/f6fbd9f9c3f0a548cd95b839d4187d6308b13b78
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/manual-packages/mu4e/package.nix  | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/mu4e/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/mu4e/package.nix
index 240cde006300..d556470c4c3f 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/mu4e/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/mu4e/package.nix
@@ -14,6 +14,13 @@ elpaBuild {
 
   dontUnpack = false;
 
+  postPatch = ''
+    substituteInPlace share/emacs/site-lisp/mu4e/mu4e-server.el \
+      --replace-fail \
+     'mu4e-mu-binary (executable-find "mu")' \
+     'mu4e-mu-binary "${lib.getExe mu}"'
+  '';
+
   # prepare a multi-file package tar archive according to info
   # "(elisp) Multi-file Packages" for elpaBuild to install
   postBuild = ''
