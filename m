From: "Olmo Kramer" <olmo@codegrade.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] signaturepdf: Fix postInstall hook
Date: Sun, 07 Jan 2024 14:18:04 +0000
Message-ID: <279381.patch.c74d8906b525@nixpkgs.nixlore.dev>
In-Reply-To: <279381@nixpkgs.nixlore.dev>
References: <279381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279381/commits/c74d8906b5251e0aa9e872ba06d0d16f60c0a54c
X-GitHub-Login: olmokramer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/signaturepdf/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/signaturepdf/package.nix b/pkgs/by-name/si/signaturepdf/package.nix
index d7d18509ac51..34eaab9213ed 100644
--- a/pkgs/by-name/si/signaturepdf/package.nix
+++ b/pkgs/by-name/si/signaturepdf/package.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
       --run 'echo "You may now open a web browser on http://localhost:$port"' \
       --add-flags '-S "localhost:$port" -t public'
 
-    runHook preInstall
+    runHook postInstall
   '';
 
   meta = with lib; {
