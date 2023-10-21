From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drawio: unbreak on darwin
Date: Sat, 21 Oct 2023 12:49:17 +0000
Message-ID: <262081.rc1367724152@nixpkgs.nixlore.dev>
In-Reply-To: <262081.rc1367531498@nixpkgs.nixlore.dev>
References: <262081@nixpkgs.nixlore.dev> <262081.rc1367531498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262081#discussion_r1367724152
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/drawio/default.nix b/pkgs/applications/graphics/drawio/default.nix
> @@ -65,6 +71,11 @@ stdenv.mkDerivation rec {
>    installPhase = ''
>      runHook preInstall
>  
> +  '' + lib.optionalString stdenv.isDarwin ''
> +    mkdir -p $out/{Applications,bin}
> +    mv dist/mac*/draw.io.app $out/Applications
> +    makeWrapper $out/Applications/draw.io.app/Contents/MacOS/draw.io $out/bin/drawio

`$out/bin/drawio` will then be unable to find files in the macOS bundle by relative paths.

```
[1021/144723.293589:FATAL:electron_main_delegate_mac.mm(71)] Unable to find helper app
```
