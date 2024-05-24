From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] hareHook: init
Date: Fri, 24 May 2024 12:28:09 +0000
Message-ID: <295155.c2129416707@nixpkgs.nixlore.dev>
In-Reply-To: <295155@nixpkgs.nixlore.dev>
References: <295155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295155#issuecomment-2129416707
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>
> ah, i'm really sorry for not following through with this. this seems like a fine approach though 👍
>

No worries, this is voluntary work after all.

> > +  harePropagationInputs = builtins.filter (
> +    drv:
> +    builtins.any (inputName: lib.getName drv == inputName) [
> +      "harec"
> +      "qbe"
> +    ]
> +  ) hare.nativeBuildInputs;
>
> it may be less fragile to expose these in hare's `passthru` attribute and then reference them here as `harePropagationInputs = [ hare.passthru.harec hare.passthru.qbe ];`

You're right: I've changed `harePropagationInputs` to use the
`passthru`'s attributes of hare (`harec` and `qbe`), being the latter a
passthru attribute from harec, since it and hare must always have the
same qbe.

>
> >  }
>  
> +# Hare's stdlib should come after its third party libs, since the latter may
> +# expand or shadow the former.
> +readonly hareSetStdlibPhase='
> +addToSearchPath HAREPATH ***@***.***_stdlib@"
> +'
> +readonly hareInfoPhase='
> +echoCmd "HARECACHE" "$HARECACHE"
> +echoCmd "HAREPATH" "$HAREPATH"
> +echoCmd "hare" "$(command -v hare)"
> +echoCmd "hare-native" "$(command -v hare-native)"
> +'
> +prePhases="hareSetStdlibPhase hareInfoPhase"
>
> i think this should be `prePhases+= ...`, i.e. append instead of assign.
>

Changed to `prePhases+=("hareSetStdlibPhase" "hareInfoPhase")`
