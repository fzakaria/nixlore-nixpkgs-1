From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] tuba: fix clang build
Date: Wed, 06 Dec 2023 23:39:30 +0000
Message-ID: <272575.patch.126cac648a7f@nixpkgs.nixlore.dev>
In-Reply-To: <272575@nixpkgs.nixlore.dev>
References: <272575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272575/commits/126cac648a7f8bd1c18b6d217d819ef0891c8ec8
X-GitHub-Login: StarkZarn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1c6cc8ed6eb14e245966f8b7d5754bd647526c22)
---
 pkgs/applications/misc/tuba/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/misc/tuba/default.nix b/pkgs/applications/misc/tuba/default.nix
index 03d7c4303d61..b8948f7d809c 100644
--- a/pkgs/applications/misc/tuba/default.nix
+++ b/pkgs/applications/misc/tuba/default.nix
@@ -67,6 +67,8 @@ stdenv.mkDerivation rec {
     gst-plugins-bad
   ]);
 
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=int-conversion";
+
   passthru = {
     updateScript = nix-update-script { };
   };
