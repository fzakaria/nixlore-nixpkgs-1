From: "5225225" <5225225@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maim: use std=c++17 to build
Date: Mon, 24 Feb 2025 01:36:27 +0000
Message-ID: <384652.patch.69379f609c35@nixpkgs.nixlore.dev>
In-Reply-To: <384652@nixpkgs.nixlore.dev>
References: <384652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384652/commits/69379f609c358466f532c603827831096af83fee
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It uses ICU which requires C++17
---
 pkgs/by-name/ma/maim/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ma/maim/package.nix b/pkgs/by-name/ma/maim/package.nix
index 5afa385cff78..41e94e16d600 100644
--- a/pkgs/by-name/ma/maim/package.nix
+++ b/pkgs/by-name/ma/maim/package.nix
@@ -52,6 +52,8 @@ stdenv.mkDerivation rec {
     icu
   ];
 
+  env.NIX_CFLAGS_COMPILE = "-std=c++17";
+
   doCheck = false;
 
   meta = with lib; {
