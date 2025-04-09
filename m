From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/21] haskellPackages.kind-generics-th: fix build
Date: Wed, 09 Apr 2025 19:22:50 +0000
Message-ID: <397451.patch.53ce2260d453@nixpkgs.nixlore.dev>
In-Reply-To: <397451@nixpkgs.nixlore.dev>
References: <397451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397451/commits/53ce2260d45385d2859145fb17d77c1f9d6a6675
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 1d4653a4e52c..cef3b544b584 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3021,6 +3021,11 @@ self: super:
 
   # 2025-04-09: missing dependency - somehow it's not listed on hackage
   broadcast-chan = addExtraLibrary self.conduit super.broadcast-chan;
+
+  # 2025-04-09: jailbreak to allow template-haskell >= 2.21, th-abstraction >= 0.7
+  kind-generics-th =
+    assert super.kind-generics-th.version == "0.2.3.3";
+    doJailbreak super.kind-generics-th;
 }
 // import ./configuration-tensorflow.nix { inherit pkgs haskellLib; } self super
 
