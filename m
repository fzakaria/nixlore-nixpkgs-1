From: "Marc Scholten" <marc@digitallyinduced.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elmPackages.elm: don't check aeson
Date: Sat, 01 Feb 2025 19:38:12 +0000
Message-ID: <378618.patch.84686c203a56@nixpkgs.nixlore.dev>
In-Reply-To: <378618@nixpkgs.nixlore.dev>
References: <378618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378618/commits/84686c203a56d8b6af8baed988922c4d2b9a8f9d
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking aeson fails as it depends on nothunks < 0.3, but we provide nothunks >= 0.3. Jailbreaking doesn't work in this context, so I disabled the tests instead.
---
 pkgs/development/compilers/elm/packages/ghc9_6/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/elm/packages/ghc9_6/default.nix b/pkgs/development/compilers/elm/packages/ghc9_6/default.nix
index c9ad34e70a81..534724422fb5 100644
--- a/pkgs/development/compilers/elm/packages/ghc9_6/default.nix
+++ b/pkgs/development/compilers/elm/packages/ghc9_6/default.nix
@@ -47,5 +47,7 @@ pkgs.haskell.packages.ghc96.override {
       ansi-wl-pprint = overrideCabal (drv: {
         jailbreak = true;
       }) (self.callPackage ./ansi-wl-pprint { });
+
+      aeson = overrideCabal (drv: { doCheck = false; }) super.aeson;
     };
 }
