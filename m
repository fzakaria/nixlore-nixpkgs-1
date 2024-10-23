From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grimblast: patch shebang in `.grimblast-wrapped`
Date: Wed, 23 Oct 2024 20:18:59 +0000
Message-ID: <350782.patch.b7bf09a38838@nixpkgs.nixlore.dev>
In-Reply-To: <350782@nixpkgs.nixlore.dev>
References: <350782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350782/commits/b7bf09a38838a21a64d35d75ccf1d17fa3238f0c
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`strictDeps` is used so `bash` is not in `buildInputs` just because it's in
`common-path.nix`
---
 pkgs/by-name/gr/grimblast/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gr/grimblast/package.nix b/pkgs/by-name/gr/grimblast/package.nix
index bd6c6301a1d0..dce239d1cb59 100644
--- a/pkgs/by-name/gr/grimblast/package.nix
+++ b/pkgs/by-name/gr/grimblast/package.nix
@@ -11,6 +11,7 @@
 , libnotify
 , slurp
 , wl-clipboard
+, bash
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -31,6 +32,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     scdoc
   ];
 
+  buildInputs = [ bash ];
+
   makeFlags = [
     "PREFIX=$(out)"
   ];
