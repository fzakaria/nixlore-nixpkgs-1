From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] livebook: Use `mix release` to build instead of escript
Date: Wed, 24 Jan 2024 12:01:54 +0000
Message-ID: <283447.c1907991230@nixpkgs.nixlore.dev>
In-Reply-To: <283447@nixpkgs.nixlore.dev>
References: <283447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283447#issuecomment-1907991230
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GitHub ate my comment on the change, so I'll post it here.

> I think the separation [between environment and environmentFile] makes sense.

Does it, though?  I think I'd be pretty confused as a user if I saw both of these options.  It would not at all be obvious to me that you're supposed to use both, one for secrets and one for other options.  I'd also be wondering how the two options merge.

How about not having the `environment` option at all and instead documenting the use of `pkgs.writeText` to inline the options in the nix file?  We can then add the appropriate warning about storing secrets in the nix store in the docs.
