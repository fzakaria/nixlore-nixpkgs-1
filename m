From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/18] fetchgit: set meta.repository attribute
Date: Sat, 30 Mar 2024 17:50:21 +0000
Message-ID: <300286.patch.b7b120cf854f@nixpkgs.nixlore.dev>
In-Reply-To: <300286@nixpkgs.nixlore.dev>
References: <300286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300286/commits/b7b120cf854ffa84c0eb8eb6f020467510126341
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgit/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
index 66bb3b7c09ff..184c49c3318f 100644
--- a/pkgs/build-support/fetchgit/default.nix
+++ b/pkgs/build-support/fetchgit/default.nix
@@ -101,10 +101,14 @@ stdenvNoCC.mkDerivation {
   ];
 
 
-  inherit preferLocalBuild meta allowedRequisites;
+  inherit preferLocalBuild allowedRequisites;
 
   passthru = {
     gitRepoUrl = url;
   };
+
+  meta = {
+    repository = [ url ];
+  } // meta;
 }
 )
