From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] glab: use nix-update-script
Date: Sat, 21 Dec 2024 15:30:34 +0000
Message-ID: <367129.patch.e99e84c210cd@nixpkgs.nixlore.dev>
In-Reply-To: <367129@nixpkgs.nixlore.dev>
References: <367129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367129/commits/e99e84c210cdb7a4655b9abd1046d2118d82857a
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 115df1c2cf0f7ada4bbf0311fc452975df69b113)
---
 pkgs/by-name/gl/glab/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gl/glab/package.nix b/pkgs/by-name/gl/glab/package.nix
index 9f29550ee58b..365067dd98a9 100644
--- a/pkgs/by-name/gl/glab/package.nix
+++ b/pkgs/by-name/gl/glab/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitLab,
   installShellFiles,
   stdenv,
+  nix-update-script,
 }:
 
 buildGo123Module rec {
@@ -43,6 +44,8 @@ buildGo123Module rec {
       --zsh <($out/bin/glab completion -s zsh)
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "GitLab CLI tool bringing GitLab to your command line";
     license = lib.licenses.mit;
