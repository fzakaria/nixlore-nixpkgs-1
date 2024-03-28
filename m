From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinentry_mac: fix mainProgram name
Date: Thu, 28 Mar 2024 15:16:21 +0000
Message-ID: <299366.rc1543155175@nixpkgs.nixlore.dev>
In-Reply-To: <299366.patch.69d879dec3bd@nixpkgs.nixlore.dev>
References: <299366@nixpkgs.nixlore.dev> <299366.patch.69d879dec3bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299366#discussion_r1543155175
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pinentry/mac.nix b/pkgs/tools/security/pinentry/mac.nix
> @@ -43,8 +43,11 @@ stdenv.mkDerivation rec {
> [...]
>  
>    installPhase = ''
> -    mkdir -p $out/Applications
> +    mkdir -p $out/Applications $out/bin
>      mv macosx/pinentry-mac.app $out/Applications
> +
> +    # Compatibility with `lib.getExe`
> +    ln -s $out/Applications/pinentry-mac.app/Contents/MacOS/pinentry-mac $out/bin/pinentry-mac

```suggestion
    makeWrapper $out/Applications/pinentry-mac.app/Contents/MacOS/pinentry-mac $out/bin/pinentry-mac
```

with `makeWrapper` or `makeBinaryWrapper` added to `nativeBuildInputs`. A soft link won't give you an `$out/bin/pinentry-mac` with basic functionality.
