From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/21] haskellPackages.hw-int: fix build
Date: Wed, 09 Apr 2025 19:22:39 +0000
Message-ID: <397451.patch.a8744e2567c1@nixpkgs.nixlore.dev>
In-Reply-To: <397451@nixpkgs.nixlore.dev>
References: <397451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397451/commits/a8744e2567c153ca93757eac0cc66a6c904694f5
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 44c3fda19d46..d5442ddf7d23 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2969,6 +2969,11 @@ self: super:
     }))
 
   ];
+
+  # 2025-04-09: jailbreak to allow hedgehog >= 1.5
+  hw-int =
+    assert super.hw-int.version == "0.0.2.0";
+    doJailbreak super.hw-int;
 }
 // import ./configuration-tensorflow.nix { inherit pkgs haskellLib; } self super
 
