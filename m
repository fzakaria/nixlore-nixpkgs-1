From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/21] haskellPackages.pipes-text: fix build
Date: Wed, 09 Apr 2025 19:22:47 +0000
Message-ID: <397451.patch.6ec28177e872@nixpkgs.nixlore.dev>
In-Reply-To: <397451@nixpkgs.nixlore.dev>
References: <397451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397451/commits/6ec28177e8725ffb50f27e8e4e683144042f909f
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index e2d427138239..278427bd3d35 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3008,6 +3008,11 @@ self: super:
   hasql-streams-core =
     assert super.hasql-streams-core.version == "0.1.0.0";
     doJailbreak super.hasql-streams-core;
+
+  # 2025-04-09: jailbreak to allow bytestring >= 0.12, text >= 2.1
+  pipes-text =
+    assert super.pipes-text.version == "1.0.1";
+    doJailbreak super.pipes-text;
 }
 // import ./configuration-tensorflow.nix { inherit pkgs haskellLib; } self super
 
