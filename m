From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildLuarocksPackage: cannot build package that depends on luarocks
Date: Fri, 31 May 2024 14:53:40 +0000
Message-ID: <316009.c2142440609@nixpkgs.nixlore.dev>
In-Reply-To: <316009@nixpkgs.nixlore.dev>
References: <316009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316009#issuecomment-2142440609
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for creating the test repo, it's helpful. I've looked at the generated LUAROCKS_CONFIG and all looks good and I think luarocks just doesn't recognize the installed luarocks because of https://github.com/luarocks/luarocks/issues/1659

My first thought would have been to rename the current luarocks into a luarocks_bootstrap and add a generated `luarocks` derivation, for which we could run the tests without the cyclic dependency luarocks -> busted -> luarocks. 
While this might be the best outcome longterm, I am looking into the quickfix which would be to generate the manifest for the current luarocks
