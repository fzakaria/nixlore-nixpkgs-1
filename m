From: "Caleb Maclennan" <caleb@alerque.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] decasify: drop obsolete workaround for fetchCargoTarball triggering configure
Date: Fri, 06 Dec 2024 21:05:48 +0000
Message-ID: <362570.patch.9bde82f503b1@nixpkgs.nixlore.dev>
In-Reply-To: <362570@nixpkgs.nixlore.dev>
References: <362570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362570/commits/9bde82f503b18120f1b04c1b76076ab23abd45c1
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/decasify/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/de/decasify/package.nix b/pkgs/by-name/de/decasify/package.nix
index ce832d4d10d9..c45c48185103 100644
--- a/pkgs/by-name/de/decasify/package.nix
+++ b/pkgs/by-name/de/decasify/package.nix
@@ -24,8 +24,6 @@ stdenv.mkDerivation (finalAttrs: {
   cargoDeps = rustPlatform.fetchCargoTarball {
     inherit (finalAttrs) pname version src;
     nativeBuildInputs = [ zstd ];
-    # so the cargo fetcher won't try to run the `./configure` script
-    dontConfigure = true;
     hash = "sha256-bD8MYufI87j//7dIAnCzmp4yoOaT81Zv1i7rjWpjPlc=";
   };
 
