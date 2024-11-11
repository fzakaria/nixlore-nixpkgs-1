From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] adns: modernize `installCheckPhase`
Date: Mon, 11 Nov 2024 10:17:46 +0000
Message-ID: <355171.patch.6ae57a56dcfb@nixpkgs.nixlore.dev>
In-Reply-To: <355171@nixpkgs.nixlore.dev>
References: <355171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355171/commits/6ae57a56dcfb8603debae92111d0e35f23e8c7c5
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adns/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ad/adns/package.nix b/pkgs/by-name/ad/adns/package.nix
index eff5c17fc7ef..1e9bac183dab 100644
--- a/pkgs/by-name/ad/adns/package.nix
+++ b/pkgs/by-name/ad/adns/package.nix
@@ -43,11 +43,13 @@ stdenv.mkDerivation (finalAttrs: {
     '';
 
   installCheckPhase = ''
-    set -eo pipefail
+    runHook preInstallCheck
 
     for prog in $out/bin/*; do
       $prog --help > /dev/null && echo $(basename $prog) shows usage
     done
+
+    runHook postInstallCheck
   '';
 
   passthru.updateScript = gitUpdater {
