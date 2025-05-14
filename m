From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kickoff: use `finalAttrs`
Date: Wed, 14 May 2025 15:08:11 +0000
Message-ID: <406511.rc2089175413@nixpkgs.nixlore.dev>
In-Reply-To: <406511.rc2087789958@nixpkgs.nixlore.dev>
References: <406511@nixpkgs.nixlore.dev> <406511.rc2087789958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406511#discussion_r2089175413
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kickoff/package.nix b/pkgs/by-name/ki/kickoff/package.nix
> @@ -38,7 +38,7 @@ rustPlatform.buildRustPackage rec {
>    ];
>  
>    postInstall = ''
> -    wrapProgram "$out/bin/kickoff" --prefix LD_LIBRARY_PATH : "${libPath}"
> +    wrapProgram "$out/bin/kickoff" --prefix LD_LIBRARY_PATH : "${finalAttrs.libPath}"

> Thanks for asking.
> 
> Considering I care about eval times. My impression on fixed point:
> 
> > I also heard that the use of finalAttrs can increase eval time, which is inline with other experiences / benchmarks that I made, fixed points computation like the modules and overlays are slow and we should avoid them when possible. - Mic92
> 
> Source: [#320528 (comment)](https://github.com/NixOS/nixpkgs/issues/320528#issuecomment-2175087036)
> 
> `rec` is local and faster. So I'd use fixed point only in the cases of necessity.

Oh I didn't even know, I thought it was just a matter of style. Thanks for pointing that out!
