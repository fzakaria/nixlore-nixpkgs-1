From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] haskellPackages.geomancy-layout: disable tests due to missing data
Date: Mon, 30 Jun 2025 11:34:51 +0000
Message-ID: <421219.patch.17926080cd31@nixpkgs.nixlore.dev>
In-Reply-To: <421219@nixpkgs.nixlore.dev>
References: <421219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421219/commits/17926080cd31f2f46e819ff0937680fec004da23
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 1349f367b47d..f7e81758c311 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2013,6 +2013,10 @@ with haskellLib;
   # https://github.com/mpickering/hs-speedscope/issues/16
   hs-speedscope = doJailbreak super.hs-speedscope;
 
+  # Missing test files in sdist tarball:
+  # https://gitlab.com/dpwiz/geomancy-layout/-/issues/1
+  geomancy-layout = dontCheck super.geomancy-layout;
+
   # 2025-02-11: Too strict bounds on base < 4.19, bytestring < 0.12, tasty < 1.5, tasty-quickcheck < 0.11
   blake2 = doJailbreak super.blake2;
 
