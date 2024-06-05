From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: use upstream's default cryptographic algorithms
Date: Wed, 05 Jun 2024 12:26:11 +0000
Message-ID: <316934.c2149707450@nixpkgs.nixlore.dev>
In-Reply-To: <316934@nixpkgs.nixlore.dev>
References: <316934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316934#issuecomment-2149707450
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Alternatives are to have an option `enableMozillaRecommendations` (or whoever we're trusting, and I'd like us to select _one_ guide, if any).

That would be similar to eg. `services.nginx.recommendedTlsSettings`, which might probably be even preferable to the `hardened.nix` module, since if we want this in the `hardened` module it could still be included there via `services.openssh.enableMozillaRecommendations` (if the maintainers (ping @joachifm and @emilazy) of `hardened.nix` feel inclined to do).

> We could fix that by using lib.mkDefault

With the `enableMozillaRecommendations` option it would also address that issue since overriding is a single `mkForce` away.
