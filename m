From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dkjson
Date: Tue, 08 Oct 2024 01:53:47 +0000
Message-ID: <345965.c2398473029@nixpkgs.nixlore.dev>
In-Reply-To: <345965@nixpkgs.nixlore.dev>
References: <345965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345965#issuecomment-2398473029
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like luarocks-nix is fetching hash using [nix-prefetch-url](https://github.com/nix-community/luarocks-nix/blob/9d0440da358eac11afdbef392e2cf3272a8c7101/src/luarocks/cmd/nix.lua#L100) which gives me that `builtins.fetchurl` hash. 

```bash
nix-prefetch-url http://dkolf.de/dkjson-lua/dkjson-2.8.tar.gz
path is '/nix/store/6nm14d7995c8la0fbza855azwij2s0q8-dkjson-2.8.tar.gz'
0js9z5ja3ws1i9gj2m673459rwm0gadxbf86mcif7d8286h61yh9
```

The fetcher is determined by the [url](https://github.com/nix-community/luarocks-nix/blob/9d0440da358eac11afdbef392e2cf3272a8c7101/src/luarocks/cmd/nix.lua#L225-L236)  that is passed in from the associated [rockspec](https://github.com/nix-community/luarocks-nix/blob/9d0440da358eac11afdbef392e2cf3272a8c7101/src/luarocks/cmd/nix.lua#L544) file
