From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] prrte/pmix: major updates
Date: Sun, 06 Jul 2025 12:26:42 +0000
Message-ID: <411370.c3041415181@nixpkgs.nixlore.dev>
In-Reply-To: <411370@nixpkgs.nixlore.dev>
References: <411370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411370#issuecomment-3041415181
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm not sure what is the idea you are suggesting regarding `SOURCE_DATE_EPOCH`
> 
> I suggest delete env SOURCE_DATE_EPOCH in openmpi recipe as it will be handled by nix stdenv.

-------

> # For pmix/prrte
> 
> we can add something similar in openmpi to ensure reproducible build. See https://github.com/openpmix/openpmix/blob/v6.0.0/docs/release-notes.rst https://github.com/openpmix/prrte/blob/v4.0.0/docs/release-notes.rst
> 
> ```
>   env = {
>     USER = "nixbld";
>     HOSTNAME = "localhost";
>     // SOURCE_DATE_EPOCH = "315532800";
>   };
> ```
> 
> Note env SOURCE_DATE_EPOCH is set by default in stdenv, we do not need this in pmix/prrte/openmpi.

You linked only release notes of prrte and pmix, which don't set this environment variable. I don't see any evidence that the same applies for openmpi, so I will not remove `env.SOURCE_DATE_EPOCH` for it.
