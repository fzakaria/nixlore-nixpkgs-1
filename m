From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/21] freedv: remove code for macOS < 11
Date: Sat, 04 Jan 2025 22:10:58 +0000
Message-ID: <370995.patch.bb698ad42ac3@nixpkgs.nixlore.dev>
In-Reply-To: <370995@nixpkgs.nixlore.dev>
References: <370995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370995/commits/bb698ad42ac3a9a949e5ec8a13c948545edcb8dd
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/freedv/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/applications/radio/freedv/default.nix b/pkgs/applications/radio/freedv/default.nix
index d53f67031600..678cc378ecc0 100644
--- a/pkgs/applications/radio/freedv/default.nix
+++ b/pkgs/applications/radio/freedv/default.nix
@@ -74,10 +74,6 @@ stdenv.mkDerivation rec {
     "-DUSE_PULSEAUDIO:BOOL=${if pulseSupport then "TRUE" else "FALSE"}"
   ];
 
-  env.NIX_CFLAGS_COMPILE = toString (lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
-    "-DAPPLE_OLD_XCODE"
-  ]);
-
   doCheck = true;
 
   postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
