From: "panicgh" <79252025+panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waf: make PYTHONPATH extensible (#408825)
Date: Sun, 01 Jun 2025 18:41:44 +0000
Message-ID: <412997.patch.e845e7404f39@nixpkgs.nixlore.dev>
In-Reply-To: <412997@nixpkgs.nixlore.dev>
References: <412997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412997/commits/e845e7404f39cb89cbc4297823257404bd1426df
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrapping waf with "--set" prevents other python packages in
nativeBuildInputs to be used in a wscript. Wrapping with "--prefix"
allows us to overcome this limitation.

(cherry picked from commit 662ade6aeb71043fcbf3f69a870d342b678e8d24)
---
 pkgs/by-name/wa/waf/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wa/waf/package.nix b/pkgs/by-name/wa/waf/package.nix
index e4a3262a8d12..2902a7fe55ca 100644
--- a/pkgs/by-name/wa/waf/package.nix
+++ b/pkgs/by-name/wa/waf/package.nix
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preInstall
 
     install -D waf "$out"/bin/waf
-    wrapProgram "$out"/bin/waf --set PYTHONPATH "$out"/${python3.sitePackages}
+    wrapProgram "$out"/bin/waf --prefix PYTHONPATH : "$out"/${python3.sitePackages}
     mkdir -p "$out"/${python3.sitePackages}/
     cp -r waflib "$out"/${python3.sitePackages}/
     runHook postInstall
