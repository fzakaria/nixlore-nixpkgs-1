From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pc: 0.4 -> 0.6
Date: Thu, 27 Mar 2025 19:46:29 +0000
Message-ID: <393811.patch.3cbe4dca916b@nixpkgs.nixlore.dev>
In-Reply-To: <393811@nixpkgs.nixlore.dev>
References: <393811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393811/commits/3cbe4dca916b2a4d9f87288264638952c628b5c2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pc/pc/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pc/pc/package.nix b/pkgs/by-name/pc/pc/package.nix
index 9abcda1d567b..d8bf35a59b51 100644
--- a/pkgs/by-name/pc/pc/package.nix
+++ b/pkgs/by-name/pc/pc/package.nix
@@ -8,18 +8,24 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pc";
-  version = "0.4";
+  version = "0.6";
 
   src = fetchFromSourcehut {
     owner = "~ft";
     repo = "pc";
     rev = finalAttrs.version;
-    hash = "sha256-fzEDI20o5ROY9n/QRzCW66iCKYaBbI++Taur6EoA0wA=";
+    hash = "sha256-hmFzFaBMb/hqKqc+2hYda1+iowWhs/pC+6LPPhhqzJo=";
   };
 
   nativeBuildInputs = [ byacc ];
   makeFlags = [ "PREFIX=$(out)" ];
 
+  env.NIX_CFLAGS_COMPILE = toString (
+    lib.optionals stdenv.hostPlatform.isDarwin [
+      "-Wno-error=implicit-function-declaration"
+    ]
+  );
+
   strictDeps = true;
 
   enableParallelBuilding = true;
