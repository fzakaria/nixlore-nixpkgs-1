From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sogo: fix build
Date: Fri, 01 Dec 2023 10:45:47 +0000
Message-ID: <271416.patch.04adde8bc84e@nixpkgs.nixlore.dev>
In-Reply-To: <271416@nixpkgs.nixlore.dev>
References: <271416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271416/commits/04adde8bc84e4071e71ea123c4b7b92672182d62
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ce06b17376c821979a7d6c236d4d86a3e8cff456)
---
 pkgs/servers/web-apps/sogo/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/web-apps/sogo/default.nix b/pkgs/servers/web-apps/sogo/default.nix
index 9d2be51a548e..44065af46d4f 100644
--- a/pkgs/servers/web-apps/sogo/default.nix
+++ b/pkgs/servers/web-apps/sogo/default.nix
@@ -45,6 +45,8 @@ gnustep.stdenv.mkDerivation rec {
     "--enable-mfa"
   ];
 
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types -Wno-error=int-conversion -Wno-error=implicit-int";
+
   preFixup = ''
     # Create gnustep.conf
     mkdir -p $out/share/GNUstep
