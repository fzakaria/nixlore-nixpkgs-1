From: "Sebastian Gabriel Trzpiot" <dev@trzpiot.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prusa-slicer: mark broken for Darwin
Date: Wed, 24 Jan 2024 15:20:47 +0000
Message-ID: <283524.patch.3bc1d27aa3f5@nixpkgs.nixlore.dev>
In-Reply-To: <283524@nixpkgs.nixlore.dev>
References: <283524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283524/commits/3bc1d27aa3f583fca1807cae86ee4f29301ecc9d
X-GitHub-Login: trzpiot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See: https://github.com/NixOS/nixpkgs/issues/282618
---
 pkgs/applications/misc/prusa-slicer/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/misc/prusa-slicer/default.nix b/pkgs/applications/misc/prusa-slicer/default.nix
index ab13a68d60e5..ea2fcf9e09eb 100644
--- a/pkgs/applications/misc/prusa-slicer/default.nix
+++ b/pkgs/applications/misc/prusa-slicer/default.nix
@@ -192,5 +192,9 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with maintainers; [ moredread tweber tmarkus ];
   } // lib.optionalAttrs (stdenv.isDarwin) {
     mainProgram = "PrusaSlicer";
+    # Reported on 2024-01-21
+    # Error: binary_function can't be found
+    # https://github.com/NixOS/nixpkgs/issues/282618
+    broken = true;
   };
 })
