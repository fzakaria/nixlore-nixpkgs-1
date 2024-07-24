From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] emacsPackages.evil-markdown: implement passthru.updateScript
Date: Wed, 24 Jul 2024 14:57:37 +0000
Message-ID: <329670.patch.8957ac63a2d1@nixpkgs.nixlore.dev>
In-Reply-To: <329670@nixpkgs.nixlore.dev>
References: <329670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329670/commits/8957ac63a2d11dcb4e8c171b24b955cb1dfde1fa
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/manual-packages/evil-markdown/default.nix   | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/evil-markdown/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/evil-markdown/default.nix
index f210907ffeda..57249b72fbb8 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/evil-markdown/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/evil-markdown/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   markdown-mode,
   melpaBuild,
+  unstableGitUpdater,
 }:
 
 melpaBuild {
@@ -22,6 +23,8 @@ melpaBuild {
     markdown-mode
   ];
 
+  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
+
   meta = {
     homepage = "https://github.com/Somelauw/evil-markdown";
     description = "Integrates Emacs evil and markdown";
