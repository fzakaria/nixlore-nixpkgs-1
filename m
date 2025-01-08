From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] drat-trim: add install hooks
Date: Wed, 08 Jan 2025 07:28:06 +0000
Message-ID: <372049.patch.bca68f0f56ed@nixpkgs.nixlore.dev>
In-Reply-To: <372049@nixpkgs.nixlore.dev>
References: <372049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372049/commits/bca68f0f56edc59dd4350821e16ee13abe9ed984
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drat-trim/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/dr/drat-trim/package.nix b/pkgs/by-name/dr/drat-trim/package.nix
index c348ae329036..e51aebd6ea9f 100644
--- a/pkgs/by-name/dr/drat-trim/package.nix
+++ b/pkgs/by-name/dr/drat-trim/package.nix
@@ -30,7 +30,11 @@ stdenv.mkDerivation {
   '';
 
   installPhase = ''
+    runHook preInstall
+
     install -Dt $out/bin drat-trim lrat-check
+
+    runHook postInstall
   '';
 
   meta = with lib; {
