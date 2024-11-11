From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] p11-kit: fix check flag conditionalization
Date: Mon, 11 Nov 2024 16:46:24 +0000
Message-ID: <355233.patch.2cb56f387af6@nixpkgs.nixlore.dev>
In-Reply-To: <355233@nixpkgs.nixlore.dev>
References: <355233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355233/commits/2cb56f387af6364695f4d5b2dd779bcd3849d89b
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: 34f5abab7a2e7b02d4ca67bf4ea1b0979f061dcf
---
 pkgs/by-name/p1/p11-kit/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/p1/p11-kit/package.nix b/pkgs/by-name/p1/p11-kit/package.nix
index cd041289a6a2..316265e07bef 100644
--- a/pkgs/by-name/p1/p11-kit/package.nix
+++ b/pkgs/by-name/p1/p11-kit/package.nix
@@ -60,7 +60,7 @@ stdenv.mkDerivation rec {
     ]))
   ];
 
-  mesonCheckFlags = lib.optionals (stdenv.buildPlatform.isDarwin && stdenv.buildPlatform.isx86_64) [
+  ${if stdenv.buildPlatform.isDarwin && stdenv.buildPlatform.isx86_64 then "mesonCheckFlags" else null} = [
     # Tests regularly exceed the default timeout on `x86_64-darwin`.
     "--timeout-multiplier=0"
   ];
