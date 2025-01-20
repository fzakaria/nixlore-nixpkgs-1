From: "Even Brenden" <evenbrenden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.unleah-client-haskell-core: Jailbreak
Date: Mon, 20 Jan 2025 14:35:14 +0000
Message-ID: <375324.patch.00666463c6be@nixpkgs.nixlore.dev>
In-Reply-To: <375324@nixpkgs.nixlore.dev>
References: <375324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375324/commits/00666463c6be004adfdd53e8fbb15ce70a520c54
X-GitHub-Login: evenbrenden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 32c8b9917678..7d3fcced1f7d 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2919,7 +2919,9 @@ self: super: {
   unleash-client-haskell = doJailbreak super.unleash-client-haskell;
 
   # Tests rely on (missing) submodule
-  unleash-client-haskell-core = dontCheck super.unleash-client-haskell-core;
+  # Too strict bounds on aeson, text and text-show
+  # https://github.com/finn-no/unleash-client-haskell-core/issues/24
+  unleash-client-haskell-core = doJailbreak (dontCheck super.unleash-client-haskell-core);
 
   # Workaround for Cabal failing to find nonexistent SDL2 library?!
   # https://github.com/NixOS/nixpkgs/issues/260863
