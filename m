From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tonelib-metal: 1.2.6 -> 1.3.0
Date: Mon, 09 Dec 2024 16:50:08 +0000
Message-ID: <360197.rc1876336096@nixpkgs.nixlore.dev>
In-Reply-To: <360197.patch.75c8475e4560@nixpkgs.nixlore.dev>
References: <360197@nixpkgs.nixlore.dev> <360197.patch.75c8475e4560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360197#discussion_r1876336096
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tonelib-metal/package.nix b/pkgs/by-name/to/tonelib-metal/package.nix
> @@ -43,19 +46,21 @@ stdenv.mkDerivation rec {
> [...]
> -  unpackCmd = "dpkg -x $curSrc source";
> -
>    installPhase = ''
> -    mv usr $out
> +    runHook preInstall
> +
> +    cp -r usr $out
>      substituteInPlace $out/share/applications/ToneLib-Metal.desktop --replace /usr/ $out/

```suggestion
    substituteInPlace $out/share/applications/ToneLib-Metal.desktop \
      --replace-fail /usr/ $out/
```
