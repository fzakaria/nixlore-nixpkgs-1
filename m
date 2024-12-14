From: "piegames" <git@piegames.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/16] paperjam: Fix invalid string escape
Date: Sat, 14 Dec 2024 13:24:45 +0000
Message-ID: <365186.patch.dfc3657f0f81@nixpkgs.nixlore.dev>
In-Reply-To: <365186@nixpkgs.nixlore.dev>
References: <365186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365186/commits/dfc3657f0f81391b743213794e9f3b1775e1031a
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paperjam/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/paperjam/package.nix b/pkgs/by-name/pa/paperjam/package.nix
index f71bae04ae81..ca9cbffd062d 100644
--- a/pkgs/by-name/pa/paperjam/package.nix
+++ b/pkgs/by-name/pa/paperjam/package.nix
@@ -26,8 +26,8 @@ stdenv.mkDerivation (finalAttrs: {
   makeFlags = [
     "PREFIX=$(out)"
     # prevent real build date which is impure
-    "BUILD_DATE=\<unknown\>"
-    "BUILD_COMMIT=\<unknown\>"
+    "BUILD_DATE=\\<unknown\\>"
+    "BUILD_COMMIT=\\<unknown\\>"
   ];
 
   # provide backward compatible PointerHolder, suppress deprecation warnings
