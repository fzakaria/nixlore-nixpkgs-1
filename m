From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] brotli: don't fix cmake
Date: Tue, 20 Feb 2024 10:08:17 +0000
Message-ID: <290170.patch.86ed33100967@nixpkgs.nixlore.dev>
In-Reply-To: <290170@nixpkgs.nixlore.dev>
References: <290170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290170/commits/86ed33100967ea9d7ad7dc9ff5a0ef6a313a2fac
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not necessary
---
 pkgs/tools/compression/brotli/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/compression/brotli/default.nix b/pkgs/tools/compression/brotli/default.nix
index 60429f435ec6..e2a011a50049 100644
--- a/pkgs/tools/compression/brotli/default.nix
+++ b/pkgs/tools/compression/brotli/default.nix
@@ -20,6 +20,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-MvceRcle2dSkkucC2PlsCizsIf8iv95d8Xjqew266wc=";
   };
 
+  dontFixCmake = true;
+
   patches = [
     # revert runpath change, breaks curl on darwin:
     #   https://github.com/NixOS/nixpkgs/pull/254532#issuecomment-1722337476
