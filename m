From: "Petingoso" <Petingoso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lua51Packages.nfd: fix module not loading
Date: Sat, 04 May 2024 18:49:35 +0000
Message-ID: <309026.c2094345360@nixpkgs.nixlore.dev>
In-Reply-To: <309026@nixpkgs.nixlore.dev>
References: <309026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309026#issuecomment-2094345360
X-GitHub-Login: Petingoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> sry if that was not clear, my suggestion was to add tests to this nix package because there are none while the source itself seems to have busted tests at least https://github.com/Alloyed/nativefiledialog/tree/master/lua/spec . You can see how it's done at
> 
> https://github.com/NixOS/nixpkgs/blob/73cb87fe1534b9e3a37a6c3e04e7c1001f464044/pkgs/development/lua-modules/overrides.nix#L66
> 
> (hopefully it will get easier).
> No commit in seven years though.

It actually pulls from a more modern fork, https://github.com/Vexatos/nativefiledialog.
Issue is I'm trying to go through the different phases via a nixshell but being everything wrapped in buildLuaRocksPackage I'm not understanding how to go about it as at the time of CheckPhase i don't seem to have anything built.

Right now when i trigger a CheckPhase it seems luarocks complains `Argument missing: please specify a rockspec to use on current directory.`

Being the snippet reproducible with just `doCheck = true;` inside buildLuarocksPackage

Edit: I think it has to do with buildLuarocksPackage running luarocks test on the wrong dir (https://github.com/NixOS/nixpkgs/blob/efd518852d119c174039619a8c84fd11d1afba71/pkgs/development/interpreters/lua-5/build-luarocks-package.nix#L206C1-L206C13)
