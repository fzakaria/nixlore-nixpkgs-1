From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "build(deps): bump cachix/install-nix-action from 30 to 31"
Date: Mon, 17 Mar 2025 15:27:56 +0000
Message-ID: <390695.c2729954737@nixpkgs.nixlore.dev>
In-Reply-To: <390695@nixpkgs.nixlore.dev>
References: <390695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390695#issuecomment-2729954737
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Because builtins.readFile is not creating a derivation, it's not allowed to have store path references.
> 
> Is this a Nix bug or do we need to fix the comparison script?

I think it's intentional that the string argument cannot contain store path references: https://github.com/NixOS/nix/blob/2cfd0315113edebefc38dd7f9d7dd57599629dc6/src/libexpr/primops.cc#L2308
