From: "Phillip Seeber" <phillip.seeber@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.cpython: add doJailbreak to unbreak package
Date: Sun, 19 Jan 2025 13:15:08 +0000
Message-ID: <375050.patch.65925278f6c2@nixpkgs.nixlore.dev>
In-Reply-To: <375050@nixpkgs.nixlore.dev>
References: <375050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375050/commits/65925278f6c2936a620814991c97d06625070014
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upper version bounds of bytestring and text are can be relaxed to make the package build again
---
 pkgs/development/haskell-modules/configuration-nix.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index aecc288decef..d2344ceda394 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -1534,4 +1534,7 @@ self: super: builtins.intersectAttrs super {
     torch = pkgs.libtorch-bin;
     torch_cpu = pkgs.libtorch-bin;
   }));
+
+  # Upper bounds of text and bytestring too strict: https://github.com/zsedem/haskell-cpython/pull/24
+  cpython = doJailbreak super.cpython;
 }
