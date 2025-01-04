From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Restic: add unitConfig option
Date: Sat, 04 Jan 2025 23:35:42 +0000
Message-ID: <368234.rc1903168409@nixpkgs.nixlore.dev>
In-Reply-To: <368234.patch.21fb5a168039@nixpkgs.nixlore.dev>
References: <368234@nixpkgs.nixlore.dev> <368234.patch.21fb5a168039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368234#discussion_r1903168409
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/restic.nix b/nixos/tests/restic.nix
> @@ -137,6 +137,13 @@ import ./make-test-python.nix (
>                pruneOpts = [ "--keep-last 1" ];
>                checkOpts = [ "--some-check-option" ];
>              };
> +            customUnitConfig = {
> +              inherit passwordFile paths;
> +              repository = remoteRepository;
> +              unitConfig = {
> +                documentation = [ "custom-unit-config-was-written" ];

I would add `serviceConfig = { something here };` to make sure to catch the issue with the `//` operator.
