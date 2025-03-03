From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.lsp_2_4_0_0: allow lens >= 5.3
Date: Mon, 03 Mar 2025 13:06:15 +0000
Message-ID: <386721.patch.0d0bc77720eb@nixpkgs.nixlore.dev>
In-Reply-To: <386721@nixpkgs.nixlore.dev>
References: <386721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386721/commits/0d0bc77720ebd15a7c2906d4adeb9912d660308a
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index e3785e5950ad..3cc6d90d3a2f 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1452,9 +1452,10 @@ self: super: {
       (dontCheckIf (!pkgs.postgresql.doCheck) super.persistent-postgresql);
 
   # Needs matching lsp-types
-  lsp_2_4_0_0 = super.lsp_2_4_0_0.override {
+  # Allow lens >= 5.3
+  lsp_2_4_0_0 = doDistribute (doJailbreak (super.lsp_2_4_0_0.override {
     lsp-types = self.lsp-types_2_1_1_0;
-  };
+  }));
 
   # Needs matching lsp-types;
   # Lift bound on sorted-list <0.2.2
