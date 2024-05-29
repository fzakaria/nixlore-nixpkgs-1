From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/radicle: init services
Date: Wed, 29 May 2024 08:59:16 +0000
Message-ID: <314440.rc1618502668@nixpkgs.nixlore.dev>
In-Reply-To: <314440.patch.88fb6d37e393@nixpkgs.nixlore.dev>
References: <314440@nixpkgs.nixlore.dev> <314440.patch.88fb6d37e393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314440#discussion_r1618502668
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/radicle.nix b/nixos/tests/radicle.nix
> @@ -0,0 +1,187 @@
> [...]
> +        settings = {
> +          preferredSeeds = [];
> +          node = {
> +            peers = {
> +              type = "dynamic";
> +              # Remove noisy messages "Not enough available peers to connect to"
> +              # in driverInteractive
> +              target = 0;

If you really just want this to silence the interactive driver, then set on [`interactive.nodes.need.services.radicle.settings.peers.target = 0`](https://nixos.org/manual/nixos/stable/#sec-nixos-test-interactive-configuration)?
