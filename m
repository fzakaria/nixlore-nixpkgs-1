From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yeahwm: mark broken on Linux
Date: Tue, 08 Jul 2025 14:19:22 +0000
Message-ID: <423495.patch.5afe91114d8e@nixpkgs.nixlore.dev>
In-Reply-To: <423495@nixpkgs.nixlore.dev>
References: <423495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423495/commits/5afe91114d8e471a41f9ea8a3ea1e9d8878031e6
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not build on GCC 14.

Related: #416319
---
 pkgs/by-name/ye/yeahwm/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ye/yeahwm/package.nix b/pkgs/by-name/ye/yeahwm/package.nix
index bfa2b3267973..ca2b2be76694 100644
--- a/pkgs/by-name/ye/yeahwm/package.nix
+++ b/pkgs/by-name/ye/yeahwm/package.nix
@@ -85,6 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.isc;
     mainProgram = "yeahwm";
     maintainers = with lib.maintainers; [ ];
+    broken = stdenv.hostPlatform.isLinux; # Does not build with GCC 14.
     inherit (libX11.meta) platforms;
   };
 })
