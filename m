From: "Yongun Seong" <nevivurn@nevi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] unison: 2.53.5 -> 2.53.7
Date: Thu, 07 Nov 2024 02:19:26 +0000
Message-ID: <354120.patch.ecc593842b7e@nixpkgs.nixlore.dev>
In-Reply-To: <354120@nixpkgs.nixlore.dev>
References: <354120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354120/commits/ecc593842b7e5e0cd83dbea08a0d7af67b720926
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bcpierce00/unison/compare/v2.53.5...v2.53.7
---
 pkgs/by-name/un/unison/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/un/unison/package.nix b/pkgs/by-name/un/unison/package.nix
index d0298c7f1584..ff713f0e32df 100644
--- a/pkgs/by-name/un/unison/package.nix
+++ b/pkgs/by-name/un/unison/package.nix
@@ -11,22 +11,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "unison";
-  version = "2.53.5";
+  version = "2.53.7";
 
   src = fetchFromGitHub {
     owner = "bcpierce00";
     repo = "unison";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-XCdK38jG7tRI+/Zk72JVY8a/pPJF6KVaf8l2s3hgxLs=";
+    hash = "sha256-QmYcxzsnbRDQdqkLh82OLWrLF6v3qzf1aOIcnz0kwEk=";
   };
 
   strictDeps = true;
 
-  # uimac requires xcode
-  postPatch = ''
-    sed -i -e 's/ macuimaybe//' src/Makefile
-  '';
-
   nativeBuildInputs = [ ocamlPackages.ocaml ocamlPackages.findlib ]
     ++ lib.optionals enableX11 [ copyDesktopItems wrapGAppsHook3 ];
   buildInputs = lib.optionals enableX11 [ gsettings-desktop-schemas ocamlPackages.lablgtk3 ];
