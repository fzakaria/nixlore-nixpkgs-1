From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] haskellPackages.crucible: fix build
Date: Mon, 14 Apr 2025 18:35:09 +0000
Message-ID: <398636.patch.2592ca2d8b3d@nixpkgs.nixlore.dev>
In-Reply-To: <398636@nixpkgs.nixlore.dev>
References: <398636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398636/commits/2592ca2d8b3d5c55dcb6c6f5b8298236931afacc
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index e84eaff4ed23..2e5ca46fcb1c 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3057,6 +3057,11 @@ self: super:
   hw-bits =
     assert super.hw-bits.version == "0.7.2.2";
     doJailbreak super.hw-bits;
+
+  # 2025-04-13: jailbreak to allow th-abstraction >= 0.7
+  crucible =
+    assert super.crucible.version == "0.7.2";
+    doJailbreak super.crucible;
 }
 // import ./configuration-tensorflow.nix { inherit pkgs haskellLib; } self super
 
