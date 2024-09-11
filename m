From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] steam: decimate
Date: Wed, 11 Sep 2024 19:28:37 +0000
Message-ID: <341219.rc1755463717@nixpkgs.nixlore.dev>
In-Reply-To: <341219.patch.a3ccb7f562a9@nixpkgs.nixlore.dev>
References: <341219@nixpkgs.nixlore.dev> <341219.patch.a3ccb7f562a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341219#discussion_r1755463717
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
> @@ -46,14 +51,12 @@ let
> [...]
> -
> +  # Prepend /lib64 and /lib32 to LD_LIBRARY_PATH so Nixpkgs tools running from Steam
> +  # don't end up choosing Steam Runtime libraries, because LD_LIBRARY_PATH beats
> +  # DT_RUNPATH. This is a horrible hack.
>    # Zachtronics and a few other studios expect STEAM_LD_LIBRARY_PATH to be present
>    exportLDPath = ''
> -    export LD_LIBRARY_PATH=${lib.concatStringsSep ":" ldPath}''${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH
> +    export LD_LIBRARY_PATH=/lib64:/lib32:$LD_LIBRARY_PATH

I think you probably still want the `''${LD_LIBRARY_PATH:+:}` part. Otherwise, it's possible for this to become `LD_LIBRARY_PATH=/lib64:/lib32:` (note the empty segment at the end), which could cause issues for some things.
```suggestion
    export LD_LIBRARY_PATH=/lib64:/lib32''${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH
```
