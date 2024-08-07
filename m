From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sherlock: remove uses of with lib
Date: Wed, 07 Aug 2024 23:53:03 +0000
Message-ID: <333115.patch.d0d10b0a445a@nixpkgs.nixlore.dev>
In-Reply-To: <333115@nixpkgs.nixlore.dev>
References: <333115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333115/commits/d0d10b0a445afd8b9c756cbfaeefb8a3e5d82cd1
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/sherlock/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sh/sherlock/package.nix b/pkgs/by-name/sh/sherlock/package.nix
index 4d7cb6a688a0..9d96cc3da382 100644
--- a/pkgs/by-name/sh/sherlock/package.nix
+++ b/pkgs/by-name/sh/sherlock/package.nix
@@ -3,7 +3,6 @@
   fetchFromGitHub,
   makeWrapper,
   python3,
-  unstableGitUpdater,
   poetry,
 }:
 
@@ -75,11 +74,11 @@ python3.pkgs.buildPythonApplication rec {
     "'not online'"
   ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://sherlock-project.github.io/";
     description = "Hunt down social media accounts by username across social networks";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     mainProgram = "sherlock";
-    maintainers = with maintainers; [ applePrincess ];
+    maintainers = with lib.maintainers; [ applePrincess ];
   };
 }
