From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jbigkit: fix postInstall hook (make it unconditionnal)
Date: Sat, 22 Mar 2025 01:00:05 +0000
Message-ID: <391994.patch.270bf2663a94@nixpkgs.nixlore.dev>
In-Reply-To: <391994@nixpkgs.nixlore.dev>
References: <391994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391994/commits/270bf2663a94d4ee3ae15023a7980adc66f02f69
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jb/jbigkit/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/jb/jbigkit/package.nix b/pkgs/by-name/jb/jbigkit/package.nix
index 6cc4a96d6d3c..2834d246b87c 100644
--- a/pkgs/by-name/jb/jbigkit/package.nix
+++ b/pkgs/by-name/jb/jbigkit/package.nix
@@ -82,7 +82,8 @@ stdenv.mkDerivation (finalAttrs: {
         ln -sv "$lib.${finalAttrs.version}" "$out/lib/$lib"
         ln -sv "$out/lib/$lib.${finalAttrs.version}" "$out/lib/$lib.0"
       done
-
+    ''
+    + ''
       runHook postInstall
     '';
 
