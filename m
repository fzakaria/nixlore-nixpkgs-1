From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jwasm: fix install path
Date: Mon, 09 Sep 2024 19:29:24 +0000
Message-ID: <340850.patch.3db409b5cbf4@nixpkgs.nixlore.dev>
In-Reply-To: <340850@nixpkgs.nixlore.dev>
References: <340850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340850/commits/3db409b5cbf484b2f50329cf0251f8418f519b97
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jw/jwasm/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/jw/jwasm/package.nix b/pkgs/by-name/jw/jwasm/package.nix
index 8a1390aac9f5..a1cf1a9cf5c0 100644
--- a/pkgs/by-name/jw/jwasm/package.nix
+++ b/pkgs/by-name/jw/jwasm/package.nix
@@ -25,6 +25,10 @@ stdenv.mkDerivation (finalAttrs: {
       --replace "/usr/local/bin" "${placeholder "out"}/bin"
   '';
 
+  preInstall = ''
+    mkdir -p ${placeholder "out"}/bin
+  '';
+
   postInstall = ''
     install -Dpm644 $src/Html/License.html \
                     $src/Html/Manual.html \
@@ -36,6 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/Baron-von-Riedesel/JWasm/";
     description = "MASM-compatible x86 assembler";
     changelog = "https://github.com/Baron-von-Riedesel/JWasm/releases/tag/${finalAttrs.src.rev}";
+    mainProgram = "jwasm";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ AndersonTorres ];
     platforms = lib.platforms.unix;
