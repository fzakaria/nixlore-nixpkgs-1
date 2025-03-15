From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] postgresql: provide PL/Perl, PL/Python and PL/Tcl as packages
Date: Sat, 15 Mar 2025 10:36:35 +0000
Message-ID: <385859.c2726427895@nixpkgs.nixlore.dev>
In-Reply-To: <385859@nixpkgs.nixlore.dev>
References: <385859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385859#issuecomment-2726427895
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now, wouldn't it be easier to give the wrapper the ability to not only add postgresql extensions to its env, but also tcl/perl/python packages? E.g.
> 
> ```nix
> postgresql.buildEnv {
>   postgresqlExtensions = ps: [ ... ];
>   python3Packages = ps: [ ... ];
>   python3Interpreter = pkgs.python3;
> }
> ```

One thing that came to my mind is how to deal with 3rd party extensions implementing procedural languages - those might need a similar interface.

We currently package PL/R and PL/v8, but there are others like PL/Rust, PL/Haskell, PL/Java etc. as well. I assume some of those might need similar interfaces to provide packages - so it would be more consistent overall to have all of them work the same way instead of having some of them work via `postgresql.buildEnv` and others via the extension itself.
