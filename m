From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gqlgenc: avoid with lib;
Date: Tue, 15 Apr 2025 14:28:06 +0000
Message-ID: <398878.patch.79a6b7912bcd@nixpkgs.nixlore.dev>
In-Reply-To: <398878@nixpkgs.nixlore.dev>
References: <398878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398878/commits/79a6b7912bcd826f465f5cdc325b7fa3d181cbe7
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gq/gqlgenc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gq/gqlgenc/package.nix b/pkgs/by-name/gq/gqlgenc/package.nix
index b38a620da2e4..fdf28ea3d6db 100644
--- a/pkgs/by-name/gq/gqlgenc/package.nix
+++ b/pkgs/by-name/gq/gqlgenc/package.nix
@@ -37,11 +37,11 @@ buildGoModule (finalAttrs: {
   # panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted
   __darwinAllowLocalNetworking = true;
 
-  meta = with lib; {
+  meta = {
     description = "Go tool for building GraphQL client with gqlgen";
     mainProgram = "gqlgenc";
     homepage = "https://github.com/Yamashou/gqlgenc";
-    license = licenses.mit;
-    maintainers = with maintainers; [ wattmto ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ wattmto ];
   };
 })
