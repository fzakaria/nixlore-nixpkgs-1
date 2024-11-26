From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Tue, 26 Nov 2024 15:14:01 +0000
Message-ID: <332699.rc1858730714@nixpkgs.nixlore.dev>
In-Reply-To: <332699.patch.ee64681a635b@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev> <332699.patch.ee64681a635b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1858730714
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/finance/taler/exchange.nix b/nixos/modules/services/finance/taler/exchange.nix
> @@ -0,0 +1,148 @@
> [...]
> +    "secmod-eddsa"
> +    "secmod-rsa"
> +  ];
> +in
> +
> +{
> +  imports = [
> +    (import ./common.nix { inherit talerComponent servicesDB servicesNoDB; })

When I tried to do something similar to this in the matrix-synapse module, both @SuperSandro2000 and @Ma27 got the heebie-jeebies.

I'm not really sure of a much better solution, but I think generally people might have some apprehensions about not importing all the things through the module list.

I still run my synapse module with this, and its been fine for years, so I dont mind, but I'm calling attention to this in case anyone else has feedback here/missed something.
