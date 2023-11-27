From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lanzaboote-tool: fix `mainProgram`
Date: Mon, 27 Nov 2023 18:50:11 +0000
Message-ID: <270461.patch.c7726bf93cc5@nixpkgs.nixlore.dev>
In-Reply-To: <270461@nixpkgs.nixlore.dev>
References: <270461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270461/commits/c7726bf93cc5f51a5ba4c82d57fe7e06c1db3469
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, we knew how to wrap `lzbt` properly, but now, we cannot anymore.
---
 pkgs/by-name/la/lanzaboote-tool/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/la/lanzaboote-tool/package.nix b/pkgs/by-name/la/lanzaboote-tool/package.nix
index 3a87faf77cc5..9bdc22841f62 100644
--- a/pkgs/by-name/la/lanzaboote-tool/package.nix
+++ b/pkgs/by-name/la/lanzaboote-tool/package.nix
@@ -53,7 +53,7 @@ rustPlatform.buildRustPackage rec {
     description = "Lanzaboote UEFI tooling for SecureBoot enablement on NixOS systems";
     homepage = "https://github.com/nix-community/lanzaboote";
     license = licenses.gpl3Only;
-    mainProgram = "lzbt";
+    mainProgram = "lzbt-unwrapped";
     maintainers = with maintainers; [
       raitobezarius
       nikstur
