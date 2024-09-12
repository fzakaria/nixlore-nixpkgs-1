From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `luarocks-packages-updater` script is flaky
Date: Thu, 12 Sep 2024 12:03:25 +0000
Message-ID: <339236.c2346101507@nixpkgs.nixlore.dev>
In-Reply-To: <339236@nixpkgs.nixlore.dev>
References: <339236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339236#issuecomment-2346101507
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is caused by [lpeg's src](https://luarocks.org/manifests/gvvaughan/lpeg-1.1.0-1.rockspec): [http://www.inf.puc-rio.br/~roberto/lpeg/lpeg-1.1.0.tar.gz](http://www.inf.puc-rio.br/~roberto/lpeg/lpeg-1.1.0.tar.gz) being 404.
The script calls [`luarocks nix --maintainers=vyp`](https://github.com/NixOS/nixpkgs/blob/280db3decab4cbeb22a4599bd472229ab74d25e1/pkgs/by-name/lu/luarocks-packages-updater/updater.py#L169-L200) which itself calls [`nix-prefetch-url`](https://github.com/nix-community/luarocks-nix/blob/9d0440da358eac11afdbef392e2cf3272a8c7101/src/luarocks/cmd/nix.lua#L100) which fails to download the source and returns `null`.

I propose to remove the package. Does someone has a better solution ?
