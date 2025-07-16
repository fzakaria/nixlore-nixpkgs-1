From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: axel
Date: Wed, 16 Jul 2025 23:40:12 +0000
Message-ID: <425275.c3081795806@nixpkgs.nixlore.dev>
In-Reply-To: <425275@nixpkgs.nixlore.dev>
References: <425275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425275#issuecomment-3081795806
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm having the same problem and tried to solve it. Using the following on the axel derivation goes further:
> 
> ```
>   autoreconfFlags = ''-fvi -I ${gettext}/share/gettext/m4'';
> ```
> 
> To build, I've used this:
> 
> ```
> nix-shell -I nixpkgs=. -p axel
> ```
> 
> But there is still an error when building:
> 
> ```
> ...
> make  all-recursive
> make[1]: Entering directory '/build/source'
> Making all in po
> make[2]: Entering directory '/build/source/po'
> make[2]: *** No rule to make target '/config.status', needed by 'Makefile'.  Stop.
> make[2]: Leaving directory '/build/source/po'
> make[1]: *** [Makefile:921: all-recursive] Error 1
> make[1]: Leaving directory '/build/source'
> make: *** [Makefile:471: all] Error 2
> ```
> 
> I don't have time to work on this right now, but if someone can, please share.

I think we can do the same patch as https://github.com/NixOS/nixpkgs/pull/425574
