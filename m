From: "Rebecca Turner" <rbt@sent.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gitleaks: Add `nix-update-script`
Date: Tue, 15 Oct 2024 23:33:45 +0000
Message-ID: <348923.patch.18196014aaca@nixpkgs.nixlore.dev>
In-Reply-To: <348923@nixpkgs.nixlore.dev>
References: <348923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348923/commits/18196014aaca193f2ca7a04511f41655ca112dee
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will make `nix-shell maintainers/scripts/update.nix --argstr
package gitleaks` work.
---
 pkgs/tools/security/gitleaks/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/security/gitleaks/default.nix b/pkgs/tools/security/gitleaks/default.nix
index 3a961dc97882..e807c255b523 100644
--- a/pkgs/tools/security/gitleaks/default.nix
+++ b/pkgs/tools/security/gitleaks/default.nix
@@ -6,6 +6,7 @@
   gitleaks,
   installShellFiles,
   testers,
+  nix-update-script,
 }:
 
 buildGoModule rec {
@@ -44,6 +45,8 @@ buildGoModule rec {
     command = "${pname} version";
   };
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "Scan git repos (or files) for secrets";
     longDescription = ''
