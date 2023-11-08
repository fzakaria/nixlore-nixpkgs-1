From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskellPackages.SHA: disable tests on aarch32
Date: Wed, 08 Nov 2023 07:56:56 +0000
Message-ID: <266213.patch.f91e3ca7f4e4@nixpkgs.nixlore.dev>
In-Reply-To: <266213@nixpkgs.nixlore.dev>
References: <266213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266213/commits/f91e3ca7f4e4df10588aad46d7257e57a47985d7
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-arm.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-arm.nix b/pkgs/development/haskell-modules/configuration-arm.nix
index 54aa44efb488..641d36a9860e 100644
--- a/pkgs/development/haskell-modules/configuration-arm.nix
+++ b/pkgs/development/haskell-modules/configuration-arm.nix
@@ -124,4 +124,7 @@ self: super: {
   # KAT/ECB/D2 test segfaults on armv7l
   # https://github.com/haskell-crypto/cryptonite/issues/367
   cryptonite = dontCheck super.cryptonite;
+
+  # https://github.com/GaloisInc/SHA/issues/16
+  SHA = dontCheck super.SHA;
 }
