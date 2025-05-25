From: "paepckehh" <paepckehh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/readeck: improve systemd start target
Date: Sun, 25 May 2025 18:51:16 +0000
Message-ID: <410871.c2908003144@nixpkgs.nixlore.dev>
In-Reply-To: <410871@nixpkgs.nixlore.dev>
References: <410871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410871#issuecomment-2908003144
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You don't seem to be the only one that got into the footgun of the secret key generation problem. I don't think your example is great though as the secret key ends up in clean in the nix store.
> 
> The correct way to do is to use `environmentFile` for setting the secret key. The explanation that it should be used to set the secret key is in the option description, but maybe we should explain it more clearly?

Yes, I tripped on that part too. Thats why the example is hard-wired to localhost-only.
The example should only allow a quick bootstrap - to explore the service ui via localhost-only.

With the current example the service just plain fails, because the executeable wants to
auto-configure the config.toml (r/o file in nix store) and crashes. Thats where 50% just
move on to try the next similar service integration. 

At the moment you want decide to bind your config to a public IP interface you have to make 
a lot of other changes and take more decisions (postgresdb, ...)

Because of the nature of nixos exposing the (git-) repo itself and include all input-parameters
to represent the nix store integrity hash, the env var trick to hide the secret fails with nixos.

The only valid run-time secret protection solution would be adding a native secretKeyFile option
for (r-)agenix and soaps and transform the secret into the corresponding env var at service runtime.

I would like to make a proposal via a follow-up PR for that within the next weeks. 
(Needs some real world testing and maybe some 2nd opinion reviews.)
