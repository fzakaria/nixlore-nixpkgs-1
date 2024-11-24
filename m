From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ams-lv2: Mark broken
Date: Sun, 24 Nov 2024 12:10:10 +0000
Message-ID: <358694.patch.8a2c9b9a50e2@nixpkgs.nixlore.dev>
In-Reply-To: <358694@nixpkgs.nixlore.dev>
References: <358694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358694/commits/8a2c9b9a50e20835b0a542a1d27bf06c623e7c42
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit daf338866c371404efa98a33994942e55087afab)
---
 pkgs/by-name/am/ams-lv2/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/am/ams-lv2/package.nix b/pkgs/by-name/am/ams-lv2/package.nix
index 6195a5a4b46e..8f88551ddfb5 100644
--- a/pkgs/by-name/am/ams-lv2/package.nix
+++ b/pkgs/by-name/am/ams-lv2/package.nix
@@ -29,5 +29,7 @@ stdenv.mkDerivation  rec {
     platforms = platforms.linux;
     # Build uses `-msse` and `-mfpmath=sse`
     badPlatforms = [ "aarch64-linux" ];
+    # `ModuleNotFoundError: No module named 'imp'`
+    broken = true;
   };
 }
