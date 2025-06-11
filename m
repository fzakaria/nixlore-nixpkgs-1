From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dfx: init at 0.27.0
Date: Wed, 11 Jun 2025 20:28:21 +0000
Message-ID: <415275.c2964061565@nixpkgs.nixlore.dev>
In-Reply-To: <415275@nixpkgs.nixlore.dev>
References: <415275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415275#issuecomment-2964061565
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah pretty sure this is IFD. I'll give it a try. ~To me we should just set `outputHash{,Mode,Algo}` in the derivation to make it work. Not the best, but it will be sort-of reproducible.~ Edit: this isn't possible as FODs aren't allowed to reference any store paths...

I'm leaning towards either vendoring the asset sources.json (maybe with an update script) or trying to build the package twice (once for assets, then copy those assets somewhere, then do the actual build which then in turn shouldn't be a FOD)
