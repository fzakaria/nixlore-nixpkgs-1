From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/21] haskellPackages.hasql-streams-core: fix build
Date: Wed, 09 Apr 2025 19:22:45 +0000
Message-ID: <397451.patch.fa5bd70fbf18@nixpkgs.nixlore.dev>
In-Reply-To: <397451@nixpkgs.nixlore.dev>
References: <397451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397451/commits/fa5bd70fbf18cfbef3ed4beac6b6062d8d620ef4
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 28338eec393b..e2d427138239 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3003,6 +3003,11 @@ self: super:
   egison-pattern-src-th-mode =
     assert super.egison-pattern-src-th-mode.version == "0.2.1.2";
     doJailbreak super.egison-pattern-src-th-mode;
+
+  # 2025-04-09: jailbreak to allow base >= 4.17, hasql >= 1.6, hasql-transaction-io >= 0.2
+  hasql-streams-core =
+    assert super.hasql-streams-core.version == "0.1.0.0";
+    doJailbreak super.hasql-streams-core;
 }
 // import ./configuration-tensorflow.nix { inherit pkgs haskellLib; } self super
 
