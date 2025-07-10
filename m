From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/20] opencode: remove unnecessary `mkdir` in `installPhase`
Date: Thu, 10 Jul 2025 20:51:51 +0000
Message-ID: <424150.patch.1a8d88e6042c@nixpkgs.nixlore.dev>
In-Reply-To: <424150@nixpkgs.nixlore.dev>
References: <424150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424150/commits/1a8d88e6042c9508f40d8dbe60d83ea63062448a
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit dabbedd709d4e740a76b7e888a5a0bb6c983f3cd)
---
 pkgs/by-name/op/opencode/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index 57ffe8253858..0268c74af6ca 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -144,7 +144,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/bin
     install -Dm755 opencode $out/bin/opencode
 
     runHook postInstall
