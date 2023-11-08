From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.crypton: disable tests on aarch32
Date: Wed, 08 Nov 2023 07:56:57 +0000
Message-ID: <266213.patch.7d6b5c5bd61a@nixpkgs.nixlore.dev>
In-Reply-To: <266213@nixpkgs.nixlore.dev>
References: <266213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266213/commits/7d6b5c5bd61afdf3f0e3ccecd7ef5490f96fbf2b
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-arm.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-arm.nix b/pkgs/development/haskell-modules/configuration-arm.nix
index 641d36a9860e..8436002ced5a 100644
--- a/pkgs/development/haskell-modules/configuration-arm.nix
+++ b/pkgs/development/haskell-modules/configuration-arm.nix
@@ -125,6 +125,10 @@ self: super: {
   # https://github.com/haskell-crypto/cryptonite/issues/367
   cryptonite = dontCheck super.cryptonite;
 
+  # https://github.com/kazu-yamamoto/crypton/issues/25
+  crypton = dontCheck super.crypton;
+  crypton_0_33 = dontCheck super.crypton_0_33;
+
   # https://github.com/GaloisInc/SHA/issues/16
   SHA = dontCheck super.SHA;
 }
