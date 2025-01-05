From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] haskellPackages.lsp_2_4_0_0: allow lens >= 5.3
Date: Sun, 05 Jan 2025 01:30:36 +0000
Message-ID: <371032.patch.f58de0aaf994@nixpkgs.nixlore.dev>
In-Reply-To: <371032@nixpkgs.nixlore.dev>
References: <371032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371032/commits/f58de0aaf994cc71867e877ecf001541677479f7
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 6cd62bff35f3..f0fc6e9eee48 100644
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
