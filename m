From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] 1fps: add darwin support
Date: Sun, 27 Oct 2024 19:01:53 +0000
Message-ID: <351731.patch.30236536e59d@nixpkgs.nixlore.dev>
In-Reply-To: <351731@nixpkgs.nixlore.dev>
References: <351731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351731/commits/30236536e59d170ea461d50c527cb3c15f01d2f8
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_1/_1fps/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/_1/_1fps/package.nix b/pkgs/by-name/_1/_1fps/package.nix
index a8ec077491ce..197a12a90747 100644
--- a/pkgs/by-name/_1/_1fps/package.nix
+++ b/pkgs/by-name/_1/_1fps/package.nix
@@ -3,6 +3,8 @@
   fetchFromGitHub,
   buildGoModule,
   xorg,
+  stdenv,
+  apple-sdk_14,
 }:
 buildGoModule rec {
   pname = "1fps";
@@ -23,7 +25,7 @@ buildGoModule rec {
     xorg.libX11
     xorg.libXtst
     xorg.libXi
-  ];
+  ] ++ lib.optional stdenv.hostPlatform.isDarwin apple-sdk_14;
 
   meta = {
     description = "Encrypted Screen Sharing";
