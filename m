From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.akonadi: fix typo, again
Date: Mon, 03 Mar 2025 16:59:10 +0000
Message-ID: <386788.patch.85cc96a7902f@nixpkgs.nixlore.dev>
In-Reply-To: <386788@nixpkgs.nixlore.dev>
References: <386788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386788/commits/85cc96a7902fce301e65c6296ec9bcd425f22588
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry my brain is cooked
---
 pkgs/kde/gear/akonadi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/kde/gear/akonadi/default.nix b/pkgs/kde/gear/akonadi/default.nix
index 272395e46aba..e54e8ae37e4c 100644
--- a/pkgs/kde/gear/akonadi/default.nix
+++ b/pkgs/kde/gear/akonadi/default.nix
@@ -56,10 +56,10 @@ mkKdeDerivation {
     ''
       mkdir -p $out/nix-support
     ''
-    + lib.optional (backend == "mysql") ''
+    + lib.optionalString (backend == "mysql") ''
       echo "${mariadb}" > $out/nix-support/depends
     ''
-    + lib.optional (backend == "postgres") ''
+    + lib.optionalString (backend == "postgres") ''
       echo "${postgresql}" > $out/nix-support/depends
     '';
 }
