From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] clevis: rework - finalAttrs
Date: Fri, 08 Mar 2024 17:17:46 +0000
Message-ID: <294314.patch.9957f043cc07@nixpkgs.nixlore.dev>
In-Reply-To: <294314@nixpkgs.nixlore.dev>
References: <294314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294314/commits/9957f043cc071b89c23b8ea853090b7a75382a1e
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clevis/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/cl/clevis/package.nix b/pkgs/by-name/cl/clevis/package.nix
index 59bee8fc959f..e6793dc2566c 100644
--- a/pkgs/by-name/cl/clevis/package.nix
+++ b/pkgs/by-name/cl/clevis/package.nix
@@ -20,14 +20,14 @@
   tpm2-tools,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "clevis";
   version = "19";
 
   src = fetchFromGitHub {
     owner = "latchset";
-    repo = pname;
-    rev = "refs/tags/v${version}";
+    repo = "clevis";
+    rev = "refs/tags/v${finalAttrs.version}";
     hash = "sha256-3J3ti/jRiv+p3eVvJD7u0ko28rPd8Gte0mCJaVaqyOs=";
   };
 
@@ -89,8 +89,8 @@ stdenv.mkDerivation rec {
       to provide automated decryption of data or even automated unlocking of
       LUKS volumes.
     '';
-    changelog = "https://github.com/latchset/clevis/releases/tag/v${version}";
+    changelog = "https://github.com/latchset/clevis/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ AndersonTorres ];
   };
-}
+})
