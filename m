From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] curlMinimal: disable scp support to avoid libssh2 dependency
Date: Mon, 02 Jun 2025 15:57:55 +0000
Message-ID: <413275.patch.426bb9bbda67@nixpkgs.nixlore.dev>
In-Reply-To: <413275@nixpkgs.nixlore.dev>
References: <413275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413275/commits/426bb9bbda6762d8d9068bfc1c44ed1cd8d63e2b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/curlMinimal/package.nix | 2 +-
 pkgs/top-level/all-packages.nix         | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cu/curlMinimal/package.nix b/pkgs/by-name/cu/curlMinimal/package.nix
index e84bce6fafd9..2ace8b57fca4 100644
--- a/pkgs/by-name/cu/curlMinimal/package.nix
+++ b/pkgs/by-name/cu/curlMinimal/package.nix
@@ -46,7 +46,7 @@
   libpsl,
   rtmpSupport ? false,
   rtmpdump,
-  scpSupport ? zlibSupport && !stdenv.hostPlatform.isSunOS && !stdenv.hostPlatform.isCygwin,
+  scpSupport ? false,
   libssh2,
   wolfsslSupport ? false,
   wolfssl,
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c92e41697c27..fec2a455f3ef 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2763,6 +2763,7 @@ with pkgs;
     {
       idnSupport = true;
       pslSupport = true;
+      scpSupport = !stdenv.hostPlatform.isSunOS && !stdenv.hostPlatform.isCygwin;
       zstdSupport = true;
     }
     // lib.optionalAttrs (!stdenv.hostPlatform.isStatic) {
