From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: attribute 'inputs' missing.
Date: Fri, 24 May 2024 11:24:19 +0000
Message-ID: <312026.c2129292665@nixpkgs.nixlore.dev>
In-Reply-To: <312026@nixpkgs.nixlore.dev>
References: <312026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312026#issuecomment-2129292665
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, this seems to be a skill issue, not an issue with nixpkgs or home-manager. In short, `specialArgs` in `inputs.nixpkgs.lib.nixosSystem` defines which arguments you want to pass to each separated modules. You may need something like

```nix
{
	inputs = {
		nixpkgs.url = "...";
		home-manager.url = "...";
	};

	outputs = inputs: {
		nixosConfigurations = {
			nixos-machine = inputs.nixpkgs.lib.nixosSystem {
				system = "x86_64-linux";
				# ...
				specialArgs = {
					inherit inputs;
				};
			};
		};
	};
}
```

So you can write

```nix
{ inputs, ... }:

{
	# ...
}
```

in modules.

It is worth noting that here or the nix repo issues are not very suitable places to ask questions. You can go to https://discourse.nixos.org or https://matrix.to/#/#users:nixos.org to get more help.
