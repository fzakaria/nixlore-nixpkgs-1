From: "annalee" <150648636+a-n-n-a-l-e-e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] figlet: ignore implicit-function-declaration; fix build
Date: Thu, 23 Nov 2023 17:01:12 +0000
Message-ID: <269466.patch.0e83b3bc4010@nixpkgs.nixlore.dev>
In-Reply-To: <269466@nixpkgs.nixlore.dev>
References: <269466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269466/commits/0e83b3bc40109cf0af00e2d826c598ef30391fff
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

figlet.c uses getopt from getopt.c with no function declaration.

(cherry picked from commit 8542cb349af94aea8623e3e65f0c743e34df3e5a)
---
 pkgs/tools/misc/figlet/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/misc/figlet/default.nix b/pkgs/tools/misc/figlet/default.nix
index b297b03d86ba..f959440fc2ea 100644
--- a/pkgs/tools/misc/figlet/default.nix
+++ b/pkgs/tools/misc/figlet/default.nix
@@ -23,6 +23,10 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  env = lib.optionalAttrs stdenv.cc.isClang {
+    NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
+  };
+
   makeFlags = [ "prefix=$(out)" "CC:=$(CC)" "LD:=$(CC)" ];
 
   postInstall = "cp -ar ${contributed}/* $out/share/figlet/";
