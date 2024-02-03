From: "gaurang-ingale" <gaurang-ingale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make the Logseq package accept command line arguments
Date: Sat, 03 Feb 2024 20:42:54 +0000
Message-ID: <284578.c1925450745@nixpkgs.nixlore.dev>
In-Reply-To: <284578@nixpkgs.nixlore.dev>
References: <284578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284578#issuecomment-1925450745
X-GitHub-Login: gaurang-ingale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think it makes sense to add something like this to every package. You can simply use
> 
> ```
> pkgs.stdenv.mkDerivation {
>   inherit (logseq) pname version meta;
>   dontUnpack = true;
>   dontBuild = true;
>   nativeBuildInputs = [ pkgs.makeWrapper ];
>   installPhase = ''
>     mkdir -p $out/bin
>     makeWrapper ${lib.getExe pkgs.logseq} $out/bin/logseq \
>       --add-flags ${lib.escapeShellArg "--enable-features=UseOzonePlatform"}
>   '';
> }
> ```
> 
> in your configuration.nix

Thanks for posting an example of how one could do it with `pkgs.stdenv.mkDerivation`, that certainly would be one way to do it. 

But, writing so much boilerplate just to pass a few command-line arguments is not a scalable solution. The approach this pull request takes as you already mentioned is not scalable either. I am still quite new to Nix and so don't know about other viable approaches for this. Do you know of any other solutions?
