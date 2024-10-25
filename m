From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/40] haskell.packages.ghc983.generic-arbitrary: disable broken test suite
Date: Fri, 25 Oct 2024 12:12:29 +0000
Message-ID: <351154.patch.a3532c957dcd@nixpkgs.nixlore.dev>
In-Reply-To: <351154@nixpkgs.nixlore.dev>
References: <351154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351154/commits/a3532c957dcd5e75894302a3a4d1170713d8769b
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to compile due to a newly exposed type in deepseq 1.5.10:
<https://github.com/typeable/generic-arbitrary/issues/18>.
---
 .../haskell-modules/configuration-ghc-9.8.x.nix            | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
index a34c2210e7df..91b24ebf9429 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
@@ -4,7 +4,7 @@ with haskellLib;
 
 let
   inherit (pkgs.stdenv.hostPlatform) isDarwin;
-
+  inherit (pkgs) lib;
 in
 
 self: super: {
@@ -147,3 +147,8 @@ self: super: {
   }) super.reflex;
 
 }
+// lib.optionalAttrs (lib.versionAtLeast super.ghc.version "9.8.3") {
+  # Breakage related to GHC 9.8.3 / deepseq 1.5.1.0
+  # https://github.com/typeable/generic-arbitrary/issues/18
+  generic-arbitrary = dontCheck super.generic-arbitrary;
+}
