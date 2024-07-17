From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] any-nix-shell: run preInstall/postInstall hooks, remove `with lib`
Date: Wed, 17 Jul 2024 09:08:08 +0000
Message-ID: <327866.patch.31798c17aa3e@nixpkgs.nixlore.dev>
In-Reply-To: <327866@nixpkgs.nixlore.dev>
References: <327866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327866/commits/31798c17aa3e4ff62d396d95d1e59db557295b89
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/any-nix-shell/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/any-nix-shell/package.nix b/pkgs/by-name/an/any-nix-shell/package.nix
index 9aac73163581..b22894c9b34a 100644
--- a/pkgs/by-name/an/any-nix-shell/package.nix
+++ b/pkgs/by-name/an/any-nix-shell/package.nix
@@ -20,9 +20,14 @@ stdenv.mkDerivation rec {
   };
 
   strictDeps = true;
+
   nativeBuildInputs = [ makeWrapper ];
+
   buildInputs = [ bash ];
+
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin
     cp -r bin $out
     wrapProgram $out/bin/any-nix-shell --prefix PATH ":" ${
@@ -32,13 +37,15 @@ stdenv.mkDerivation rec {
         which
       ]
     }
+
+    runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "fish, xonsh and zsh support for nix-shell";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     homepage = "https://github.com/haslersn/any-nix-shell";
-    maintainers = with maintainers; [ haslersn ];
+    maintainers = with lib.maintainers; [ haslersn ];
     mainProgram = "any-nix-shell";
   };
 }
