From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaml-language-server: fix strictDeps
Date: Fri, 07 Feb 2025 18:20:19 +0000
Message-ID: <380164.patch.7654daca5128@nixpkgs.nixlore.dev>
In-Reply-To: <380164@nixpkgs.nixlore.dev>
References: <380164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380164/commits/7654daca5128adb49c067758d27fa131036f87e4
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yaml-language-server/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yaml-language-server/package.nix b/pkgs/by-name/ya/yaml-language-server/package.nix
index 740c525f06b0..34f05c5deeef 100644
--- a/pkgs/by-name/ya/yaml-language-server/package.nix
+++ b/pkgs/by-name/ya/yaml-language-server/package.nix
@@ -29,11 +29,9 @@ stdenv.mkDerivation rec {
     makeWrapper
     fixup-yarn-lock
     yarn
-  ];
-
-  buildInputs = [
     nodejs
   ];
+  strictDeps = true;
 
   configurePhase = ''
     runHook preConfigure
