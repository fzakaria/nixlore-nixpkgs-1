From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] gost: use finalAttrs
Date: Wed, 02 Jul 2025 06:32:37 +0000
Message-ID: <421691.patch.2c47302e0faf@nixpkgs.nixlore.dev>
In-Reply-To: <421691@nixpkgs.nixlore.dev>
References: <421691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421691/commits/2c47302e0fafc863bb17ce7fe46a969e2be3a715
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gost/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gost/package.nix b/pkgs/by-name/go/gost/package.nix
index d517621fd4ae..5566540650b6 100644
--- a/pkgs/by-name/go/gost/package.nix
+++ b/pkgs/by-name/go/gost/package.nix
@@ -6,14 +6,14 @@
   versionCheckHook,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "gost";
   version = "3.0.0";
 
   src = fetchFromGitHub {
     owner = "go-gost";
     repo = "gost";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-ep3ZjD+eVKl3PuooDuYeur8xDAcyy6ww2I7f3cYG03o=";
   };
 
@@ -40,4 +40,4 @@ buildGoModule rec {
     ];
     mainProgram = "gost";
   };
-}
+})
