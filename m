From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] CoinMP: mark broken for darwin
Date: Sun, 21 Jan 2024 14:52:21 +0000
Message-ID: <282609.patch.12006d7da882@nixpkgs.nixlore.dev>
In-Reply-To: <282609@nixpkgs.nixlore.dev>
References: <282609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282609/commits/12006d7da8828bb4d9e4f5783f323de7f9c9ebba
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracking issue: https://github.com/NixOS/nixpkgs/issues/282606

log failures:

  - aarch64-darwin: https://hydra.nixos.org/build/246540922/nixlog/1
  - x86_64-darwin: https://hydra.nixos.org/build/246525811/nixlog/1
---
 pkgs/development/libraries/CoinMP/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/libraries/CoinMP/default.nix b/pkgs/development/libraries/CoinMP/default.nix
index 25b9ba0fb574..17cadbb2bc39 100644
--- a/pkgs/development/libraries/CoinMP/default.nix
+++ b/pkgs/development/libraries/CoinMP/default.nix
@@ -18,5 +18,12 @@ stdenv.mkDerivation rec {
     description = "COIN-OR lightweight API for COIN-OR libraries CLP, CBC, and CGL";
     platforms = platforms.unix;
     license = licenses.epl10;
+    # Broken for Darwin at 2024-01-21
+    # Log failure:
+    #   aarch64-darwin: https://hydra.nixos.org/build/246540922/nixlog/1
+    #   x86_64-darwin: https://hydra.nixos.org/build/246525811/nixlog/1
+    # Tracking issue:
+    #   https://github.com/NixOS/nixpkgs/issues/282606
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
