From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] lix-doc: support path `src` instead of attribute `src`
Date: Sun, 09 Jun 2024 16:56:19 +0000
Message-ID: <318577.patch.f6c8f4adf676@nixpkgs.nixlore.dev>
In-Reply-To: <318577@nixpkgs.nixlore.dev>
References: <318577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318577/commits/f6c8f4adf6765ade77e2bd90d5b17f8e0d5235b6
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you pass `src = ./.;`, this should work.

Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 pkgs/tools/package-management/lix/doc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/lix/doc/default.nix b/pkgs/tools/package-management/lix/doc/default.nix
index c56228651cc7..b19f3bd2a170 100644
--- a/pkgs/tools/package-management/lix/doc/default.nix
+++ b/pkgs/tools/package-management/lix/doc/default.nix
@@ -8,6 +8,6 @@
 
 rustPlatform.buildRustPackage {
   pname = "lix-doc";
-  sourceRoot = "${src.name}/lix-doc";
+  sourceRoot = "${src.name or src}/lix-doc";
   inherit version src cargoHash cargoLock;
 }
