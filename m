From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/18] fetchgit: set meta.repository attribute
Date: Mon, 29 Jul 2024 02:08:08 +0000
Message-ID: <330756.patch.74ad1fdc6dc7@nixpkgs.nixlore.dev>
In-Reply-To: <330756@nixpkgs.nixlore.dev>
References: <330756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330756/commits/74ad1fdc6dc7267e00524a80606b251d2acdab13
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
