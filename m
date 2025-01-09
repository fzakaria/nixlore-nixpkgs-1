From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DuckDB Extensions
Date: Thu, 09 Jan 2025 02:57:01 +0000
Message-ID: <370630.c2579081544@nixpkgs.nixlore.dev>
In-Reply-To: <370630@nixpkgs.nixlore.dev>
References: <370630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370630#issuecomment-2579081544
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks! I forgot about extension signing so you're right - that won't be possible.
> 
> For now I took your command and created an overlay:
> 
> ```
>   nixpkgs.overlays = [
>     (final: prev: {
>       duckdb = prev.duckdb.overrideAttrs (oldAttrs: {
>         postInstall = oldAttrs.postInstall or "" + ''
>           install_name_tool -change $(otool -L $out/bin/duckdb | awk '/libc\+\+/{ print $1 }') /usr/lib/libc++.1.dylib $out/bin/duckdb
>         '';
>       });
>     })
>   ];
> ```
> 
> is that how to do things in `nix`? :)

building the extensions ourselves would be better -- the extensions are weird, they basically embed a copy of duckdb in each extension (just look at the size of each extension). but it is a bunch of work to do it a probably needs some changes in duckdb codebase too. anyway, that hack should work as long as the system `libc++` contains the symbols used by duckdb.
