From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/invidious: cleanup, allow for easy scaling and load balancing, add http3-ytproxy
Date: Tue, 07 Nov 2023 10:32:56 +0000
Message-ID: <265857.rc1384709892@nixpkgs.nixlore.dev>
In-Reply-To: <265857.patch.24e561fabca1@nixpkgs.nixlore.dev>
References: <265857@nixpkgs.nixlore.dev> <265857.patch.24e561fabca1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265857#discussion_r1384709892
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/invidious.nix b/nixos/tests/invidious.nix
> @@ -5,49 +5,75 @@ import ./make-test-python.nix ({ pkgs, ... }: {
> [...]
> -  nodes.machine = { config, lib, pkgs, ... }: {
> -    services.invidious = {
> -      enable = true;
> +  nodes = {
> +    postgres-tcp = { config, pkgs, ... }: {
> +      services.postgresql = {
> +        enable = true;
> +        package = pkgs.postgresql_14;

Since the default in nixos is now 15, I don't feel that great to only downgrade it in the tests. Can we apply one of the workaround in the init script instead?
