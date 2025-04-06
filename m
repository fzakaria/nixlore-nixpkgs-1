From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libcbor: avoid rebuilding on linux for now
Date: Sun, 06 Apr 2025 21:54:29 +0000
Message-ID: <396662.patch.bf0caab6202b@nixpkgs.nixlore.dev>
In-Reply-To: <396662@nixpkgs.nixlore.dev>
References: <396662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396662/commits/bf0caab6202b8095eb1717e360487f1a3305a8b9
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CI says
> Rebuild: linux 15669, darwin 415
---
 pkgs/by-name/li/libcbor/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libcbor/package.nix b/pkgs/by-name/li/libcbor/package.nix
index 6ac40aa1f480..a38b9cafac55 100644
--- a/pkgs/by-name/li/libcbor/package.nix
+++ b/pkgs/by-name/li/libcbor/package.nix
@@ -36,7 +36,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   # BUILD file already exists in the source
-  cmakeBuildDir = "build.dir";
+  # TODO: make unconditional on staging.
+  cmakeBuildDir = if stdenv.isDarwin then "build.dir" else null;
 
   cmakeFlags =
     lib.optional finalAttrs.finalPackage.doCheck "-DWITH_TESTS=ON"
