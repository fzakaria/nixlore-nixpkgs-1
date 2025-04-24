From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] haskellPackages.css-syntax: allow text >= 2.1
Date: Thu, 24 Apr 2025 19:01:23 +0000
Message-ID: <401526.patch.9794fbfe355c@nixpkgs.nixlore.dev>
In-Reply-To: <401526@nixpkgs.nixlore.dev>
References: <401526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401526/commits/9794fbfe355cb9e0fc6c0b399a91abea5eac7a36
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index aa999755740f..192ea2ff65d4 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3151,6 +3151,10 @@ self: super:
     assert super.ktx-codec.version == "0.0.2.1";
     doJailbreak super.ktx-codec;
 
+  # 2025-04-23: jailbreak to allow text >= 2.1
+  # https://github.com/wereHamster/haskell-css-syntax/issues/8
+  css-syntax = doJailbreak super.css-syntax;
+
   # 2025-04-13: jailbreak to allow template-haskell >= 2.17
   sr-extra = overrideCabal (drv: {
     version =
