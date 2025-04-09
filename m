From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/21] haskellPackages.cvss: fix build
Date: Wed, 09 Apr 2025 19:22:53 +0000
Message-ID: <397451.patch.081e2e15372b@nixpkgs.nixlore.dev>
In-Reply-To: <397451@nixpkgs.nixlore.dev>
References: <397451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397451/commits/081e2e15372bec995163abee56b3beb131df33cc
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index cef3b544b584..14bced8520c6 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3026,6 +3026,11 @@ self: super:
   kind-generics-th =
     assert super.kind-generics-th.version == "0.2.3.3";
     doJailbreak super.kind-generics-th;
+
+  # 2025-04-09: jailbreak to allow tasty >= 1.5
+  cvss =
+    assert super.cvss.version == "0.1";
+    doJailbreak super.cvss;
 }
 // import ./configuration-tensorflow.nix { inherit pkgs haskellLib; } self super
 
