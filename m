From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: downgrade nodejs
Date: Sat, 16 Nov 2024 13:14:25 +0000
Message-ID: <356459.c2480556852@nixpkgs.nixlore.dev>
In-Reply-To: <356459@nixpkgs.nixlore.dev>
References: <356459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356459#issuecomment-2480556852
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems good to me; I’ll give Zed users a chance to respond.
> 
> We could pick Node 22 instead, as it’s about to become the main LTS and the default for 25.05, if it’s likely that some things might use functionality not available in 20.
> 
> cc @jansol @GaetanLepage

22 also is what [Zed itself downloads](https://github.com/zed-industries/zed/blob/d664f56fac161cec8b14d9093dc553c07936fe34/crates/node_runtime/src/node_runtime.rs#L268) if no Node installation is found, so that seems fair enough.

The only concern I have is that we then have to manually update nodejs in zed-editor while sticking to `nodejs` means it will be updated automatically in the future.

Edit: Also, this should probably just take nodejs as parameter in either case and pin the version in all-packages.nix, right?
