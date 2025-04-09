From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/21] haskellPackages.array-builder: fix build
Date: Wed, 09 Apr 2025 19:22:48 +0000
Message-ID: <397451.patch.c084cf7bcd1c@nixpkgs.nixlore.dev>
In-Reply-To: <397451@nixpkgs.nixlore.dev>
References: <397451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397451/commits/c084cf7bcd1cb958cbdf7faaf9211c3bd0db060f
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 278427bd3d35..613c2ed4cf25 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3013,6 +3013,11 @@ self: super:
   pipes-text =
     assert super.pipes-text.version == "1.0.1";
     doJailbreak super.pipes-text;
+
+  # 2025-04-09: jailbreak to allow bytestring >= 0.12
+  array-builder =
+    assert super.array-builder.version == "0.1.4.1";
+    doJailbreak super.array-builder;
 }
 // import ./configuration-tensorflow.nix { inherit pkgs haskellLib; } self super
 
