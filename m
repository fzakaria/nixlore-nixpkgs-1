From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] misskey: fix darwin build
Date: Tue, 20 Aug 2024 15:26:44 +0000
Message-ID: <336087.patch.c28b31df9376@nixpkgs.nixlore.dev>
In-Reply-To: <336087@nixpkgs.nixlore.dev>
References: <336087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336087/commits/c28b31df9376cfb09b7db7aaa2e97a740b4eb02a
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/misskey/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/misskey/package.nix b/pkgs/by-name/mi/misskey/package.nix
index 1c364e7c3a5f..b655159815f2 100644
--- a/pkgs/by-name/mi/misskey/package.nix
+++ b/pkgs/by-name/mi/misskey/package.nix
@@ -11,6 +11,7 @@
   jemalloc,
   ffmpeg-headless,
   writeShellScript,
+  xcbuild,
   ...
 }:
 
@@ -32,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     pnpm.configHook
     makeWrapper
     python3
-  ];
+  ] ++ lib.optionals stdenv.isDarwin [ xcbuild.xcrun ];
 
   # https://nixos.org/manual/nixpkgs/unstable/#javascript-pnpm
   pnpmDeps = pnpm.fetchDeps {
