From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdevelop: add desktop shortcut
Date: Sat, 15 Mar 2025 20:10:27 +0000
Message-ID: <389875.rc1997280218@nixpkgs.nixlore.dev>
In-Reply-To: <389875.patch.7614bd7ea90f@nixpkgs.nixlore.dev>
References: <389875@nixpkgs.nixlore.dev> <389875.patch.7614bd7ea90f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389875#discussion_r1997280218
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gd/gdevelop/package.nix b/pkgs/by-name/gd/gdevelop/package.nix
> @@ -16,23 +16,32 @@ let
> [...]
>        throw "${pname}-${version} is not supported on ${stdenv.hostPlatform.system}";
> -
> -  appimageContents = appimageTools.extractType2 { inherit pname src; };
> -
> +  appimageContents = appimageTools.extractType2 {
> +    inherit pname version src;
> +    postExtract = ''
> +      substituteInPlace $out/gdevelop.desktop --replace-fail 'Exec=AppRun --no-sandbox %U' 'Exec=${pname}'

```suggestion
      substituteInPlace $out/gdevelop.desktop --replace-fail 'Exec=AppRun --no-sandbox %U' 'Exec=gdevelop'
```
