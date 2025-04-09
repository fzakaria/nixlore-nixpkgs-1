From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/21] haskellPackages.egison-pattern-src-th-mode: fix build
Date: Wed, 09 Apr 2025 19:22:44 +0000
Message-ID: <397451.patch.e9756bce9f0d@nixpkgs.nixlore.dev>
In-Reply-To: <397451@nixpkgs.nixlore.dev>
References: <397451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397451/commits/e9756bce9f0d53df06836a7ff49bbe8887cd962b
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index a523f4c6c0d7..28338eec393b 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2998,6 +2998,11 @@ self: super:
     #   fd:9: hPutBuf: resource vanished (Broken pipe)
     dontCheck
   ];
+
+  # 2025-04-09: jailbreak to allow mtl >= 2.3, template-haskell >= 2.17, text >= 1.3
+  egison-pattern-src-th-mode =
+    assert super.egison-pattern-src-th-mode.version == "0.2.1.2";
+    doJailbreak super.egison-pattern-src-th-mode;
 }
 // import ./configuration-tensorflow.nix { inherit pkgs haskellLib; } self super
 
