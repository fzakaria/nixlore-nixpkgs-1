From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchPypi: passthru pname, version and format
Date: Tue, 19 Nov 2024 09:09:22 +0000
Message-ID: <357204.patch.13c8ddb845ee@nixpkgs.nixlore.dev>
In-Reply-To: <357204@nixpkgs.nixlore.dev>
References: <357204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357204/commits/13c8ddb845ee5235eb2829db26c3a6f253eb3d94
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows easier overriding, especially in cases where pname isn't the same as src.pname.

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 pkgs/build-support/fetchpypi/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/fetchpypi/default.nix b/pkgs/build-support/fetchpypi/default.nix
index ebd277cd2bdf..fbaa7147745a 100644
--- a/pkgs/build-support/fetchpypi/default.nix
+++ b/pkgs/build-support/fetchpypi/default.nix
@@ -25,4 +25,5 @@ in makeOverridable( {format ? "setuptools", sha256 ? "", hash ? "", ... } @attrs
     url = computeUrl (builtins.removeAttrs attrs ["sha256" "hash"]) ;
   in fetchurl {
     inherit url sha256 hash;
+    passthru = { inherit (attrs) pname version format; };
   })
