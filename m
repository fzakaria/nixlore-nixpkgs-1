From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a `meta.instructions` field
Date: Mon, 13 Nov 2023 21:49:38 +0000
Message-ID: <267284.c1809183910@nixpkgs.nixlore.dev>
In-Reply-To: <267284@nixpkgs.nixlore.dev>
References: <267284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267284#issuecomment-1809183910
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (or maybe "realized" means something different for you than created? I’m not so sure about the actual terms)

To "realize a store path" means to either fetch it from a substituter (cache.nixos.org) or build it ([Nix reference](https://nixos.org/manual/nix/stable/command-ref/nix-store/realise.html)).

> the problem of using the creation of a store path is that it is dependent on garbage collection

Indeed it is. If the user collects garbage between nix-shell runs, the same package would be installed "for the first time" again.

> user A already installed the package, user B might not get the info (ok, this is maybe not so important after all)

I suspect most NixOS installations are effectively single-user. Or at least the NixOS installations where this proposed feature would be useful.

> One can also only make it work for imperative commands like nix-shell -p foo should always print the message of foo if it exists and nothing else…

That and `nixos-rebuild` with the package in `systemPackages` (if not present in earlier generations) would be the two major use cases I think.
