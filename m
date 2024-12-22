From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] carburetor: init at 5.0.0
Date: Sun, 22 Dec 2024 16:50:01 +0000
Message-ID: <309642.c2558516496@nixpkgs.nixlore.dev>
In-Reply-To: <309642@nixpkgs.nixlore.dev>
References: <309642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309642#issuecomment-2558516496
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should avoid patching as much as possible, much better would be
> 
> ```nix
> {
>   lib,
>   ...,
>   withObfuscated ? true,
>   withSnowflake ? true,
> }:
> {
>   ...
>   propagatedBuildInputs =
>     [ ]
>     ++ lib.optional withObfuscated obfuscated
>     ++ lib.optional withSnowflake snowflake;
>   ...
> }
> ```
> 
> Oh, this doesn't work, never mind https://framagit.org/tractor/carburetor/-/blob/main/src/actions.py?ref_type=heads#L304

I tried adding the packages. but it didn't work.
I checked the tractor dconf options:
```
('', '', '/nix/store/81ma3inbh5m1qb9kgdbs1hhnaim5r4n2-obfs4-0.4.0/bin/lyrebird', '/usr/bin/snowflake-client', '/usr/bin/conjure-client')
```
`lyrebird` is the obs4 exec that I manually added. by default it's looking for the files in `/usr/bin`
