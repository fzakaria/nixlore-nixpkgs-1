From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_5/5]_ejabberd:_imagemagick_=E2=86=92_imagemagickBig?=
Date: Mon, 02 Dec 2024 19:01:00 +0000
Message-ID: <361174.patch.5411e28e3dd4@nixpkgs.nixlore.dev>
In-Reply-To: <361174@nixpkgs.nixlore.dev>
References: <361174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361174/commits/5411e28e3dd4971d75a3b35cd911d9398afc53f1
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ej/ejabberd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ej/ejabberd/package.nix b/pkgs/by-name/ej/ejabberd/package.nix
index d22d8c866e61..30c9e9bf8110 100644
--- a/pkgs/by-name/ej/ejabberd/package.nix
+++ b/pkgs/by-name/ej/ejabberd/package.nix
@@ -35,7 +35,7 @@
   withTools ? false,
   withRedis ? false,
   withImageMagick ? false,
-  imagemagick,
+  imagemagickBig,
 }:
 
 let
@@ -206,7 +206,7 @@ stdenv.mkDerivation (finalAttrs: {
       -e "s,\(^ *ERL_LIBS=.*\),\1:$ERL_LIBS," \
       $out/sbin/ejabberdctl
     ${lib.optionalString withImageMagick ''wrapProgram $out/lib/ejabberd-*/priv/bin/captcha.sh --prefix PATH : "${
-      lib.makeBinPath [ imagemagick ]
+      lib.makeBinPath [ imagemagickBig ]
     }"''}
   '';
 
