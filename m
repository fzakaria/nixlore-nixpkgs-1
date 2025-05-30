From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 73/74] qgroundcontrol: drop unused xz-embedded buildInput
Date: Fri, 30 May 2025 07:00:32 +0000
Message-ID: <412266.patch.dc2a51409d07@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/dc2a51409d07935cafba9842f20a2d62a11b222b
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current QGC (v5.1.5) doesn't reference xz-embedded's API or build
anywhere - its own .xz decompression (src/Utilities/Compression) CPM-
fetches the full tukaani-project/xz (liblzma) instead, and there's no
vendored xz-embedded source in the tree either. Confirmed by building
without it: no change in behavior, installs cleanly.

The xz-embedded nixpkgs package itself stays - its CMake build/test
suite are general-purpose, not QGC-specific, and it has its own
upstream PR in progress (tukaani-project/xz-embedded#4) independent of
whether anything in nixpkgs currently consumes it.

Assisted-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 pkgs/by-name/qg/qgroundcontrol/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/qg/qgroundcontrol/package.nix b/pkgs/by-name/qg/qgroundcontrol/package.nix
index a0e21bb8b505..b82a989cdf86 100644
--- a/pkgs/by-name/qg/qgroundcontrol/package.nix
+++ b/pkgs/by-name/qg/qgroundcontrol/package.nix
@@ -21,7 +21,6 @@
   ulog-cpp,
   valijson,
   xz,
-  xz-embedded,
   zlib,
   zstd,
   ninja,
@@ -341,7 +340,6 @@ stdenv.mkDerivation (finalAttrs: {
     valijson
     px4-gpsdrivers
     xz
-    xz-embedded
     zlib
     zstd
   ]
