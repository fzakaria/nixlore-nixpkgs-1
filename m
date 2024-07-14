From: "dxo" <hi@d-xo.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/77] haskellPackages.with-utf8: fix build on x86 darwin.
Date: Sun, 14 Jul 2024 22:51:34 +0000
Message-ID: <327219.patch.5f2e02bafe91@nixpkgs.nixlore.dev>
In-Reply-To: <327219@nixpkgs.nixlore.dev>
References: <327219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327219/commits/5f2e02bafe9107e293ff49917bccb86c7ee770b9
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-darwin.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
index 16e5d2613fb2..73445125a0c4 100644
--- a/pkgs/development/haskell-modules/configuration-darwin.nix
+++ b/pkgs/development/haskell-modules/configuration-darwin.nix
@@ -420,4 +420,9 @@ self: super: ({
       "-p" "!/issue-108/"
     ];
   }) super.ad;
+
+  # Fixes missing libcharset.h:
+  # https://hydra.nixos.org/build/259447667
+  # not sure why this is needed only on x86 darwin. is there potentially some deeper libiconv / stdenv issue?
+  with-utf8 = overrideCabal (_ : { extraLibraries = [pkgs.libiconv]; }) super.with-utf8;
 })
