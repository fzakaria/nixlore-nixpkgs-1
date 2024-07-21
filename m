From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emacs updater: add emacs.async dependency in promise
Date: Sun, 21 Jul 2024 22:33:32 +0000
Message-ID: <329008.patch.23e718e21e40@nixpkgs.nixlore.dev>
In-Reply-To: <329008@nixpkgs.nixlore.dev>
References: <329008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329008/commits/23e718e21e40638008819a9c82f62aa77f08b82c
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/editors/emacs/elisp-packages/updater-emacs.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/updater-emacs.nix b/pkgs/applications/editors/emacs/elisp-packages/updater-emacs.nix
index a79e259357eb..f527e64f0885 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/updater-emacs.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/updater-emacs.nix
@@ -13,6 +13,8 @@ let
         rev = "4da97087c5babbd8429b5ce62a8323b9b03c6022";
         hash = "sha256-XsvPsA/lUzPWyJAdJg9XtD/vLDtk7guG7p+8ZOQ8Nno=";
       };
+
+      packageRequires = [ epkgs.async ];
     };
 
     semaphore = epkgs.melpaBuild {
