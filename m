From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nomnatong: add passthru.updateScript
Date: Tue, 26 Dec 2023 04:43:04 +0000
Message-ID: <276849.patch.3a5f598f3ae3@nixpkgs.nixlore.dev>
In-Reply-To: <276849@nixpkgs.nixlore.dev>
References: <276849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276849/commits/3a5f598f3ae3c44275f59842da93a77aebbac5dd
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nomnatong/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/no/nomnatong/package.nix b/pkgs/by-name/no/nomnatong/package.nix
index e4913f463e6b..72b51feb9769 100644
--- a/pkgs/by-name/no/nomnatong/package.nix
+++ b/pkgs/by-name/no/nomnatong/package.nix
@@ -2,6 +2,7 @@
 , stdenvNoCC
 , fetchFromGitHub
 , python3Packages
+, nix-update-script
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -41,6 +42,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "http://nomfoundation.org/nom-tools/Nom-Font";
     description = "The Hán-Nôm Coded Character Set and Nom Na Tong Regular Reference Font";
