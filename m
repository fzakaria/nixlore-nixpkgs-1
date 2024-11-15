From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] agg: disable hanging darwin Hydra builds
Date: Fri, 15 Nov 2024 16:25:27 +0000
Message-ID: <356213.patch.e5074cbb762a@nixpkgs.nixlore.dev>
In-Reply-To: <356213@nixpkgs.nixlore.dev>
References: <356213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356213/commits/e5074cbb762a7c93a13c2bf3fdba1ff9e3e685d3
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/job/nixpkgs/staging-next/agg.aarch64-darwin
(cherry picked from commit d50a3d101dfbc69833dde3775a7145cdaa827e60)
---
 pkgs/development/libraries/agg/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/agg/default.nix b/pkgs/development/libraries/agg/default.nix
index ac3f9ca951fd..06d32b07baf2 100644
--- a/pkgs/development/libraries/agg/default.nix
+++ b/pkgs/development/libraries/agg/default.nix
@@ -63,5 +63,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl2Plus;
     homepage = "http://www.antigrain.com/";
     platforms = lib.platforms.unix;
+    hydraPlatforms = lib.platforms.linux; # build hangs on both Darwin platforms, needs investigation
   };
 }
