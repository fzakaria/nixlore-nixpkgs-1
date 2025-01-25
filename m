From: "Marc Scholten" <marc@digitallyinduced.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] haskellPackages.microlens-pro: unbreak
Date: Sat, 25 Jan 2025 02:12:12 +0000
Message-ID: <376564.patch.29f311fe0afe@nixpkgs.nixlore.dev>
In-Reply-To: <376564@nixpkgs.nixlore.dev>
References: <376564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376564/commits/29f311fe0afe4499daa08dbec01d8abc2ed61177
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix/broken.yaml       | 1 -
 pkgs/development/haskell-modules/hackage-packages.nix           | 2 --
 2 files changed, 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index a0b76c871ed5..a31f2aa8035f 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -3815,7 +3815,6 @@ broken-packages:
   - MicroHs # failure in job https://hydra.nixos.org/build/276379260 at 2024-11-06
   - microlens-each # failure in job https://hydra.nixos.org/build/233253621 at 2023-09-02
   - microlens-process # failure in job https://hydra.nixos.org/build/233190805 at 2023-09-02
-  - microlens-pro # failure in job https://hydra.nixos.org/build/252733422 at 2024-03-16
   - micrologger # failure in job https://hydra.nixos.org/build/233196212 at 2023-09-02
   - micro-recursion-schemes # failure in job https://hydra.nixos.org/build/233214118 at 2023-09-02
   - microsoft-translator # failure in job https://hydra.nixos.org/build/233235928 at 2023-09-02
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 389e6567efac..2b8e065c8758 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -204727,8 +204727,6 @@ self: {
        ];
        description = "Prisms and isomorphisms for microlens";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
-       broken = true;
      }) {};
 
   "microlens-process" = callPackage
