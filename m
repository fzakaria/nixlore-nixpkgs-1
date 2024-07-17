From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] Packages too important to be orphaned
Date: Wed, 17 Jul 2024 10:42:44 +0000
Message-ID: <327779.c2232998972@nixpkgs.nixlore.dev>
In-Reply-To: <327779@nixpkgs.nixlore.dev>
References: <327779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327779#issuecomment-2232998972
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> one not reliant on grep trickery:
> 
> ```shell
> nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f ./. -qaP --json --meta --show-trace --no-allow-import-from-derivation | jq 'to_entries[] | select(.value.meta.maintainers == []) | .key' -r
> ```
> 
> https://gist.github.com/pbsds/bd6c82bd91e01d4dbc656d54a500649a

Oh wow it captures twice as much packages, I wonder where they come from
