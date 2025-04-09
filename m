From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/21] haskellPackages.ebird-api: fix build
Date: Wed, 09 Apr 2025 19:22:55 +0000
Message-ID: <397451.patch.ac8df4d02277@nixpkgs.nixlore.dev>
In-Reply-To: <397451@nixpkgs.nixlore.dev>
References: <397451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397451/commits/ac8df4d02277ff1f2e29463e10d3303bb9307b8b
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 77ccfd1542cb..f15a12df8e9c 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3033,6 +3033,11 @@ self: super:
   cvss =
     assert super.cvss.version == "0.1";
     doJailbreak super.cvss;
+
+  # 2025-04-09: jailbreak to allow aeson >= 2.2, base >= 4.19, text >= 2.1
+  ebird-api =
+    assert super.ebird-api.version == "0.2.0.0";
+    doJailbreak super.ebird-api;
 }
 // import ./configuration-tensorflow.nix { inherit pkgs haskellLib; } self super
 
