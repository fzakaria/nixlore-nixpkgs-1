From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uuu: fix passthru.updateScript version's regex to proper match the version
Date: Tue, 31 Dec 2024 19:12:03 +0000
Message-ID: <369752.patch.307acb885e53@nixpkgs.nixlore.dev>
In-Reply-To: <369752@nixpkgs.nixlore.dev>
References: <369752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369752/commits/307acb885e53acf53c795fc19ca9a9e220dcb733
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Otavio Salvador <otavio@ossystems.com.br>
---
 pkgs/by-name/uu/uuu/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/uu/uuu/package.nix b/pkgs/by-name/uu/uuu/package.nix
index 5f6bdfe368bf..23a4d7625ab5 100644
--- a/pkgs/by-name/uu/uuu/package.nix
+++ b/pkgs/by-name/uu/uuu/package.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.updateScript = nix-update-script {
     extraArgs = [
       "--version-regex"
-      "uuu_\\([0-9.]+\\)"
+      "uuu_([0-9.]+)"
     ];
   };
 
