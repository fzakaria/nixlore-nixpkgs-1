From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] dokieli: add updateScript
Date: Mon, 07 Jul 2025 06:28:35 +0000
Message-ID: <423113.patch.bb05c144ae93@nixpkgs.nixlore.dev>
In-Reply-To: <423113@nixpkgs.nixlore.dev>
References: <423113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423113/commits/bb05c144ae936af35e1b130044833ec299e023ef
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dokieli/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/do/dokieli/package.nix b/pkgs/by-name/do/dokieli/package.nix
index 2ee4ef6ef8a4..7a16484d9a5a 100644
--- a/pkgs/by-name/do/dokieli/package.nix
+++ b/pkgs/by-name/do/dokieli/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitHub,
   makeWrapper,
+  nix-update-script,
   nodePackages,
   stdenv,
   xsel,
@@ -51,6 +52,10 @@ stdenv.mkDerivation (finalAttrs: {
         --chdir $out
     '';
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
   meta = {
     description = "Clientside editor for decentralised article publishing, annotations and social interactions";
     homepage = "https://github.com/linkeddata/dokieli";
