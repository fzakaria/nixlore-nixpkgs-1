From: "Sander" <hey@sandydoo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] curl: apply patches to darwin build
Date: Thu, 23 Jan 2025 13:30:55 +0000
Message-ID: <376126.patch.9a3e4294f749@nixpkgs.nixlore.dev>
In-Reply-To: <376126@nixpkgs.nixlore.dev>
References: <376126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376126/commits/9a3e4294f74926a5c6c0ef2f0d7348988fb4dc51
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/curlMinimal/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/cu/curlMinimal/package.nix b/pkgs/by-name/cu/curlMinimal/package.nix
index 0ddcd19cd8a1..f2fffcf1e244 100644
--- a/pkgs/by-name/cu/curlMinimal/package.nix
+++ b/pkgs/by-name/cu/curlMinimal/package.nix
@@ -63,8 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-x8p9tIsJCXQ+rvNCUNoCwZvGHU8dzt1mA/EJQJU2q1Y=";
   };
 
-  # FIXME: avoid rebuilding darwin stdenv for now
-  patches = lib.optionals (!stdenv.isDarwin) [
+  patches = [
     # https://github.com/curl/curl/issues/15725
     ./fix-eventfd-free.patch
     # https://github.com/curl/curl/issues/15767
