From: "JS (normalc/ea)" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] embellish: add nix-update-script
Date: Sat, 24 May 2025 03:09:43 +0000
Message-ID: <410386.patch.e84b1b3d2df0@nixpkgs.nixlore.dev>
In-Reply-To: <410386@nixpkgs.nixlore.dev>
References: <410386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410386/commits/e84b1b3d2df0bf840527a8b926a553e8e0f01da0
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/embellish/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/em/embellish/package.nix b/pkgs/by-name/em/embellish/package.nix
index 7e3ef1eea662..0c7256568c0e 100644
--- a/pkgs/by-name/em/embellish/package.nix
+++ b/pkgs/by-name/em/embellish/package.nix
@@ -15,6 +15,7 @@
   gjs,
   gnome-autoar,
   libsoup_3,
+  nix-update-script,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "embellish";
@@ -47,6 +48,8 @@ stdenv.mkDerivation (finalAttrs: {
     libsoup_3
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "User-friendly application designed for managing Nerd Fonts on your system";
     longDescription = ''
