From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] haskellPackages.strings: fix build
Date: Mon, 14 Apr 2025 18:35:06 +0000
Message-ID: <398636.patch.9037cf4a8fa1@nixpkgs.nixlore.dev>
In-Reply-To: <398636@nixpkgs.nixlore.dev>
References: <398636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398636/commits/9037cf4a8fa14475d369f85dc714b2dfd93a94ec
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 7867817aabee..b16e50844d1f 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3042,6 +3042,11 @@ self: super:
   ebird-api =
     assert super.ebird-api.version == "0.2.0.0";
     doJailbreak super.ebird-api;
+
+  # 2025-04-13: jailbreak to allow bytestring >= 0.12
+  strings =
+    assert super.strings.version == "1.1";
+    doJailbreak super.strings;
 }
 // import ./configuration-tensorflow.nix { inherit pkgs haskellLib; } self super
 
