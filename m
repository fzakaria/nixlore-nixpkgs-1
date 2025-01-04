From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/21] junkie: remove code for macOS < 11
Date: Sat, 04 Jan 2025 22:10:56 +0000
Message-ID: <370995.patch.2d9216fa8a47@nixpkgs.nixlore.dev>
In-Reply-To: <370995@nixpkgs.nixlore.dev>
References: <370995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370995/commits/2d9216fa8a47018b3fb618cbf33bd19ec09942aa
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/junkie/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ju/junkie/package.nix b/pkgs/by-name/ju/junkie/package.nix
index 40a80f4dad30..cd4e0af4de58 100644
--- a/pkgs/by-name/ju/junkie/package.nix
+++ b/pkgs/by-name/ju/junkie/package.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
   ];
 
   # IP_DONTFRAG is defined on macOS from Big Sur
-  postPatch = lib.optionalString (lib.versionAtLeast stdenv.hostPlatform.darwinMinVersion "11") ''
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
     sed -i '10i#undef IP_DONTFRAG' include/junkie/proto/ip.h
   '';
 
