From: "Marc Scholten" <marc@digitallyinduced.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.zip: Don't check
Date: Sun, 07 Apr 2024 10:06:00 +0000
Message-ID: <302306.patch.636a1226a893@nixpkgs.nixlore.dev>
In-Reply-To: <302306@nixpkgs.nixlore.dev>
References: <302306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302306/commits/636a1226a893de34207f4737f6a45552efc65f0a
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests fail on macOS right now

https://github.com/mrkkrp/zip/issues/112
---
 pkgs/development/haskell-modules/configuration-darwin.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
index 3c8b742254a8..480059de14c0 100644
--- a/pkgs/development/haskell-modules/configuration-darwin.nix
+++ b/pkgs/development/haskell-modules/configuration-darwin.nix
@@ -303,6 +303,8 @@ self: super: ({
     stripLen = 1;
   }) super.inline-c-cpp;
 
+  # Tests fail on macOS https://github.com/mrkkrp/zip/issues/112
+  zip = dontCheck super.zip;
 } // lib.optionalAttrs pkgs.stdenv.isAarch64 {  # aarch64-darwin
 
   # https://github.com/fpco/unliftio/issues/87
