From: "Marc Scholten" <marc@digitallyinduced.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Use ghc964 for building ghc98 on darwin
Date: Mon, 18 Mar 2024 14:08:07 +0000
Message-ID: <296909.patch.8fb4bd53d675@nixpkgs.nixlore.dev>
In-Reply-To: <296909@nixpkgs.nixlore.dev>
References: <296909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296909/commits/8fb4bd53d675fa17db0e9a74ec7f3892e7652dc2
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haskell-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index b757c630420f..e6dc548c1276 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -316,6 +316,8 @@ in {
           packages.ghc963
         else if stdenv.hostPlatform.isPower64 && stdenv.hostPlatform.isLittleEndian then
           packages.ghc963
+        else if stdenv.hostPlatform.isDarwin then
+          packages.ghc964
         else
           packages.ghc963Binary;
       inherit (buildPackages.python3Packages) sphinx;
