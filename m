From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_vscode-langservers-extracted:_avoid_vscodium_ru?= =?utf-8?q?ntime_dependencies_by_=E2=80=A6?=
Date: Wed, 17 Jul 2024 12:13:05 +0000
Message-ID: <326571.rc1680945866@nixpkgs.nixlore.dev>
In-Reply-To: <326571.rc1680927647@nixpkgs.nixlore.dev>
References: <326571@nixpkgs.nixlore.dev> <326571.rc1680927647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326571#discussion_r1680945866
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/vscode-langservers-extracted/default.nix b/pkgs/development/tools/language-servers/vscode-langservers-extracted/default.nix
> @@ -1,24 +1,31 @@
> [...]
> +
>    buildPhase =
>      let
>        extensions =
>          if stdenv.isDarwin
> -        then "${vscodium}/Applications/VSCodium.app/Contents/Resources/app/extensions"
> -        else "${vscodium}/lib/vscode/resources/app/extensions";
> +        then "../Contents/Resources/app/extensions"

With this change it builds on my `aarch64-darwin` machine 

```diff
diff --git a/pkgs/development/tools/language-servers/vscode-langservers-extracted/default.nix b/pkgs/development/tools/language-servers/vscode-langservers-extracted/default.nix
index 990715278ada..063fa93c9646 100644
--- a/pkgs/development/tools/language-servers/vscode-langservers-extracted/default.nix
+++ b/pkgs/development/tools/language-servers/vscode-langservers-extracted/default.nix
@@ -24,7 +24,7 @@ buildNpmPackage rec {
     let
       extensions =
         if stdenv.isDarwin
-        then "../Contents/Resources/app/extensions"
+        then "../VSCodium.app/Contents/Resources/app/extensions"
         else "../resources/app/extensions";
     in
     ''
```

`❯ nix-build -A nodePackages.vscode-langservers-extracted .`
