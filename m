From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] jwasm: fix install path
Date: Wed, 25 Sep 2024 10:38:35 +0000
Message-ID: <344410.patch.419cfdd0c58c@nixpkgs.nixlore.dev>
In-Reply-To: <344410@nixpkgs.nixlore.dev>
References: <344410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344410/commits/419cfdd0c58c2fca6bbf6f6147037d26e24ea7ae
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3db409b5cbf484b2f50329cf0251f8418f519b97)
---
 pkgs/development/compilers/jwasm/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/compilers/jwasm/default.nix b/pkgs/development/compilers/jwasm/default.nix
index fa004bca3117..faaeae431e85 100644
--- a/pkgs/development/compilers/jwasm/default.nix
+++ b/pkgs/development/compilers/jwasm/default.nix
@@ -24,6 +24,10 @@ stdenv.mkDerivation (finalAttrs: {
       --replace "/usr/local/bin" "${placeholder "out"}/bin"
   '';
 
+  preInstall = ''
+    mkdir -p ${placeholder "out"}/bin
+  '';
+
   postInstall = ''
     install -Dpm644 $src/Html/License.html \
                     $src/Html/Manual.html \
@@ -35,6 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/Baron-von-Riedesel/JWasm/";
     description = "A MASM-compatible x86 assembler";
     changelog = "https://github.com/Baron-von-Riedesel/JWasm/releases/tag/v${finalAttrs.version}";
+    mainProgram = "jwasm";
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ AndersonTorres ];
     platforms = platforms.unix;
