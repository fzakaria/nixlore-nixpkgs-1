From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] util-linux: declare whether we have col
Date: Sun, 09 Feb 2025 17:40:53 +0000
Message-ID: <380680.patch.3cb939f7350f@nixpkgs.nixlore.dev>
In-Reply-To: <380680@nixpkgs.nixlore.dev>
References: <380680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380680/commits/3cb939f7350ffff9ef0e67eb99fde224a4d49912
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/util-linux/util-linux/commit/8886d84e25a457702b45194d69a47313f76dc6bc
---
 pkgs/by-name/ut/util-linux/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ut/util-linux/package.nix b/pkgs/by-name/ut/util-linux/package.nix
index 5917e2909be5..076c9316c158 100644
--- a/pkgs/by-name/ut/util-linux/package.nix
+++ b/pkgs/by-name/ut/util-linux/package.nix
@@ -168,6 +168,10 @@ stdenv.mkDerivation rec {
       rev-prefix = "v";
       ignoredVersions = "(-rc).*";
     };
+
+    # encode upstream assumption to be used in man-db
+    # https://github.com/util-linux/util-linux/commit/8886d84e25a457702b45194d69a47313f76dc6bc
+    hasCol = stdenv.hostPlatform.libc == "glibc";
   };
 
   meta = with lib; {
