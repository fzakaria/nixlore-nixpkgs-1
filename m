From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] haskellPackages.hoogle: use safe 0.3.20
Date: Sun, 07 Jan 2024 16:42:01 +0000
Message-ID: <279413.patch.17af309f17d1@nixpkgs.nixlore.dev>
In-Reply-To: <279413@nixpkgs.nixlore.dev>
References: <279413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279413/commits/17af309f17d12d3baeac81ccbb1089f94aef9d57
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index e91371189687..223506ab8655 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2861,4 +2861,9 @@ self: super: {
     #   repa-query, repa-scalar, repa-store, repa-stream
   ;
 
+  # 2024-01-15: needs safe >= 0.3.20
+  hoogle = super.hoogle.override {
+    safe = self.safe_0_3_20;
+  };
+
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
