From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ruff: remove duplicate cargoCheckHook
Date: Sat, 18 Jan 2025 02:05:29 +0000
Message-ID: <374697.patch.c626b2b34ce8@nixpkgs.nixlore.dev>
In-Reply-To: <374697@nixpkgs.nixlore.dev>
References: <374697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374697/commits/c626b2b34ce8ecd364b695c8d7ac14d26df1c64d
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/ruff/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/ruff/package.nix b/pkgs/by-name/ru/ruff/package.nix
index 353c57b25c4c..1873cc36cf02 100644
--- a/pkgs/by-name/ru/ruff/package.nix
+++ b/pkgs/by-name/ru/ruff/package.nix
@@ -52,9 +52,7 @@ rustPlatform.buildRustPackage rec {
   # tests do not appear to respect linker options on doctests
   # Upstream issue: https://github.com/rust-lang/cargo/issues/14189
   # This causes errors like "error: linker `cc` not found" on static builds
-  postInstallCheck = lib.optionalString (!stdenv.hostPlatform.isStatic) ''
-    cargoCheckHook
-  '';
+  doCheck = !stdenv.hostPlatform.isStatic;
 
   # Failing on darwin for an unclear reason, but probably due to sandbox.
   # According to the maintainers, those tests are from an experimental crate that isn't actually
