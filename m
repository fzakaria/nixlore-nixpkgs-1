From: =?utf-8?q?David_S=C3=A1nchez?= <davidslt+git@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] build: no default features for all non-linux
Date: Sun, 13 Oct 2024 06:05:45 +0000
Message-ID: <348196.patch.f87eb089bc41@nixpkgs.nixlore.dev>
In-Reply-To: <348196@nixpkgs.nixlore.dev>
References: <348196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348196/commits/f87eb089bc41362ebaa87f90a033d0a45dd9f45c
X-GitHub-Login: DavSanchez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/binsider/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bi/binsider/package.nix b/pkgs/by-name/bi/binsider/package.nix
index b4cf8848b3f7..02d29d61ee6d 100644
--- a/pkgs/by-name/bi/binsider/package.nix
+++ b/pkgs/by-name/bi/binsider/package.nix
@@ -18,7 +18,7 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-eBZ7zUOucarzdxTjHecUxGqUsKTQPaaotOfs/v0MxHk=";
 
-  buildNoDefaultFeatures = stdenv.isDarwin;
+  buildNoDefaultFeatures = !stdenv.isLinux;
 
   buildInputs = lib.optionals stdenv.isDarwin (
     with darwin.apple_sdk.frameworks;
