From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/54] cmake: remove obsolete Large File Support flags
Date: Sat, 29 Mar 2025 22:09:58 +0000
Message-ID: <394444.patch.cbca4728ca5b@nixpkgs.nixlore.dev>
In-Reply-To: <394444@nixpkgs.nixlore.dev>
References: <394444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394444/commits/cbca4728ca5bd095badecc4519d1a9ff338619b2
X-GitHub-Login: biodranik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was addressed upstream and the linked issue was closed.
---
 pkgs/by-name/cm/cmake/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
index 2eefa0c35d83..01cf2265ee65 100644
--- a/pkgs/by-name/cm/cmake/package.nix
+++ b/pkgs/by-name/cm/cmake/package.nix
@@ -158,11 +158,6 @@ stdenv.mkDerivation (finalAttrs: {
     "--sphinx-info"
     "--sphinx-man"
   ]
-  # Workaround https://gitlab.kitware.com/cmake/cmake/-/issues/20568
-  ++ lib.optionals stdenv.hostPlatform.is32bit [
-    "CFLAGS=-D_FILE_OFFSET_BITS=64"
-    "CXXFLAGS=-D_FILE_OFFSET_BITS=64"
-  ]
   ++ [
     "--"
     # We should set the proper `CMAKE_SYSTEM_NAME`.
