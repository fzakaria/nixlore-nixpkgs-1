From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/17] pnpm_{8,9}: remove uneeded binary files from src
Date: Sun, 25 Aug 2024 21:34:57 +0000
Message-ID: <337344.patch.b05ae8faade5@nixpkgs.nixlore.dev>
In-Reply-To: <337344@nixpkgs.nixlore.dev>
References: <337344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337344/commits/b05ae8faade5592fea2894f2a3395ac2217e107f
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 711884c56608d76285b681c5024818e5ddc76d05)
---
 pkgs/development/tools/pnpm/generic.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/tools/pnpm/generic.nix b/pkgs/development/tools/pnpm/generic.nix
index c53dfd78f673..5560f4aee6eb 100644
--- a/pkgs/development/tools/pnpm/generic.nix
+++ b/pkgs/development/tools/pnpm/generic.nix
@@ -17,6 +17,11 @@
     url = "https://registry.npmjs.org/pnpm/-/pnpm-${finalAttrs.version}.tgz";
     inherit hash;
   };
+  # Remove binary files from src, we don't need them, and this way we make sure
+  # our distribution is free of binaryNativeCode
+  preConfigure = ''
+    rm -r dist/reflink.*node dist/vendor
+  '';
 
   buildInputs = lib.optionals withNode [ nodejs ];
 
