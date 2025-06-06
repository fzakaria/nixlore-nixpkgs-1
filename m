From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] softhsm: fix and enable strictDeps
Date: Fri, 06 Jun 2025 06:54:26 +0000
Message-ID: <413602.rc2131620775@nixpkgs.nixlore.dev>
In-Reply-To: <413602.rc2131488092@nixpkgs.nixlore.dev>
References: <413602@nixpkgs.nixlore.dev> <413602.rc2131488092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413602#discussion_r2131620775
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/softhsm/package.nix b/pkgs/by-name/so/softhsm/package.nix
> @@ -24,11 +24,17 @@ stdenv.mkDerivation rec {
>      "--localstatedir=$out/var"
>    ];
>  
> +  nativeBuildInputs = [
> +    sqlite

In a way, yes.

```diff
diff --git a/pkgs/by-name/so/softhsm/package.nix b/pkgs/by-name/so/softhsm/package.nix
index 40d2c7303568..ed6188790ea5 100644
--- a/pkgs/by-name/so/softhsm/package.nix
+++ b/pkgs/by-name/so/softhsm/package.nix
@@ -22,10 +22,7 @@ stdenv.mkDerivation rec {
     "--with-objectstore-backend-db"
     "--sysconfdir=$out/etc"
     "--localstatedir=$out/var"
-  ];
-
-  nativeBuildInputs = [
-    sqlite
+    "ac_cv_path_SQLITE3=/bin/sh"
   ];
 
   buildInputs = [
```
(it only checks that the supplied path exists.)
