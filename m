From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/54] haskellPackages.stm-queue: skip flaky test case
Date: Mon, 05 May 2025 12:40:46 +0000
Message-ID: <404362.patch.fb2224d55230@nixpkgs.nixlore.dev>
In-Reply-To: <404362@nixpkgs.nixlore.dev>
References: <404362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404362/commits/fb2224d55230aafa5396b0dbc115eaf4b3d52cae
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index e2731ebc1757..d26887ab4842 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -891,6 +891,14 @@ self: super:
   # https://github.com/joeyadams/haskell-stm-delay/issues/3
   stm-delay = dontCheck super.stm-delay;
 
+  # Skip test that checks a race condition between stm and stm-queue
+  stm-queue = overrideCabal (drv: {
+    testFlags = drv.testFlags or [ ] ++ [
+      "--skip"
+      "/Data.Queue/behaves faster than TQueue in its worst case/"
+    ];
+  }) super.stm-queue;
+
   # https://github.com/pixbi/duplo/issues/25
   duplo = doJailbreak super.duplo;
 
