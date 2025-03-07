From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tamarin-prover: build using GHC 9.6 until fclabels supports >= 9.8
Date: Fri, 07 Mar 2025 13:39:36 +0000
Message-ID: <387911.patch.3a790aa56559@nixpkgs.nixlore.dev>
In-Reply-To: <387911@nixpkgs.nixlore.dev>
References: <387911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387911/commits/3a790aa5655933539abe56d95e09c138e161a8c0
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7d0afb811c7c..3bcc57cd7811 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6142,6 +6142,9 @@ with pkgs;
 
   tamarin-prover =
     (callPackage ../applications/science/logic/tamarin-prover {
+      # 2025-03-07: dependency fclabels doesn't compile with GHC >= 9.8
+      # https://github.com/sebastiaanvisser/fclabels/issues/46
+      haskellPackages = haskell.packages.ghc96;
       graphviz = graphviz-nox;
     });
 
