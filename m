From: "arcnmx" <git@git.arcn.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.ledger-bitcoin: fix build
Date: Thu, 26 Oct 2023 18:49:12 +0000
Message-ID: <263636.patch.edcac9fa0793@nixpkgs.nixlore.dev>
In-Reply-To: <263636@nixpkgs.nixlore.dev>
References: <263636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263636/commits/edcac9fa079320b2bd22e826319aa8b85418f221
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bip32 is a required dependency of ledger-bitcoin 0.2.2
---
 pkgs/development/python-modules/ledger-bitcoin/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/ledger-bitcoin/default.nix b/pkgs/development/python-modules/ledger-bitcoin/default.nix
index afffe79b26bc..c2ad7b47f6c1 100644
--- a/pkgs/development/python-modules/ledger-bitcoin/default.nix
+++ b/pkgs/development/python-modules/ledger-bitcoin/default.nix
@@ -4,6 +4,8 @@
 , setuptools
 , ledgercomm
 , packaging
+, bip32
+, coincurve
 , typing-extensions
  }:
 
@@ -25,6 +27,8 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     ledgercomm
     packaging
+    bip32
+    coincurve
     typing-extensions
   ];
 
