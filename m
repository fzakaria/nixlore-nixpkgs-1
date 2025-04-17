From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] direnv: use writableTmpDirAsHomeHook
Date: Thu, 17 Apr 2025 19:51:07 +0000
Message-ID: <399559.patch.f6110a4546e3@nixpkgs.nixlore.dev>
In-Reply-To: <399559@nixpkgs.nixlore.dev>
References: <399559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399559/commits/f6110a4546e346db841d0739e89831c54da46cf9
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/direnv/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/di/direnv/package.nix b/pkgs/by-name/di/direnv/package.nix
index 3ad784acfc22..06bcfa467f36 100644
--- a/pkgs/by-name/di/direnv/package.nix
+++ b/pkgs/by-name/di/direnv/package.nix
@@ -6,6 +6,7 @@
   bash,
   fish,
   zsh,
+  writableTmpDirAsHomeHook,
 }:
 
 buildGoModule rec {
@@ -36,11 +37,15 @@ buildGoModule rec {
   nativeCheckInputs = [
     fish
     zsh
+    writableTmpDirAsHomeHook
   ];
 
   checkPhase = ''
-    export HOME=$(mktemp -d)
+    runHook preCheck
+
     make test-go test-bash test-fish test-zsh
+
+    runHook postCheck
   '';
 
   meta = with lib; {
