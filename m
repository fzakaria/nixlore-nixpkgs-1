From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libva: fix building with llvm
Date: Thu, 25 Jul 2024 21:05:48 +0000
Message-ID: <330003.patch.a169c2d3eeac@nixpkgs.nixlore.dev>
In-Reply-To: <330003@nixpkgs.nixlore.dev>
References: <330003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330003/commits/a169c2d3eeac4bf810dff278cfb45a0aaea849a7
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libva/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/libva/default.nix b/pkgs/development/libraries/libva/default.nix
index aad42d7e51f8..a8dc727416cb 100644
--- a/pkgs/development/libraries/libva/default.nix
+++ b/pkgs/development/libraries/libva/default.nix
@@ -66,4 +66,8 @@ stdenv.mkDerivation (finalAttrs: {
       lib.systems.inspect.platformPatterns.isStatic
     ];
   };
+} // lib.optionalAttrs (stdenv.cc.bintools.isLLVM && lib.versionAtLeast stdenv.cc.bintools.version "17") {
+  NIX_LDFLAGS = "--undefined-version";
+} // lib.optionalAttrs (stdenv.targetPlatform.useLLVM or false) {
+  NIX_CFLAGS_COMPILE = "-DHAVE_SECURE_GETENV";
 })
