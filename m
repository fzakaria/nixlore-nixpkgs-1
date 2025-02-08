From: "Daniel Rolls" <daniel.rolls.27@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.aws-spend-summary: unbreak
Date: Sat, 08 Feb 2025 08:31:29 +0000
Message-ID: <380297.patch.16598c1abaf8@nixpkgs.nixlore.dev>
In-Reply-To: <380297@nixpkgs.nixlore.dev>
References: <380297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380297/commits/16598c1abaf8b6b4356cb8bf79fb22872192e53f
X-GitHub-Login: danielrolls
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index a1ec3c4c617b..d93f22a795e0 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -262,6 +262,9 @@ self: super: {
   # There are numerical tests on random data, that may fail occasionally
   lapack = dontCheck super.lapack;
 
+  # Needed until upstream fixes are pulled in
+  aws-spend-summary = doJailbreak super.aws-spend-summary;
+
   # currently, cabal-plan seems to get not much maintenance
   cabal-plan = doJailbreak super.cabal-plan;
 
