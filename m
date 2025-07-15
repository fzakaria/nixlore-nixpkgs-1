From: "Philipp Riegger" <philipp@riegger.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] resumed: switch to finalAttrs pattern
Date: Tue, 15 Jul 2025 10:53:30 +0000
Message-ID: <425386.patch.2b487a7c3fad@nixpkgs.nixlore.dev>
In-Reply-To: <425386@nixpkgs.nixlore.dev>
References: <425386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425386/commits/2b487a7c3fade7a7ced5f3bcdefa9477e1a3368a
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/resumed/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/resumed/package.nix b/pkgs/by-name/re/resumed/package.nix
index 0e1a95679313..d11e08c4e724 100644
--- a/pkgs/by-name/re/resumed/package.nix
+++ b/pkgs/by-name/re/resumed/package.nix
@@ -6,14 +6,14 @@
   chromium,
 }:
 
-buildNpmPackage rec {
+buildNpmPackage (finalAttrs: {
   pname = "resumed";
   version = "6.0.0";
 
   src = fetchFromGitHub {
     owner = "rbardini";
     repo = "resumed";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-K9F6ZxtqAQSc5Dqeoysish+xeRqDcDG/6Ynx7bTJfl8=";
   };
 
@@ -39,4 +39,4 @@ buildNpmPackage rec {
     maintainers = with maintainers; [ ambroisie ];
     mainProgram = "resumed";
   };
-}
+})
