From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] glab: use nix-update-script
Date: Fri, 20 Dec 2024 17:27:10 +0000
Message-ID: <366874.patch.115df1c2cf0f@nixpkgs.nixlore.dev>
In-Reply-To: <366874@nixpkgs.nixlore.dev>
References: <366874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366874/commits/115df1c2cf0f7ada4bbf0311fc452975df69b113
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
