From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/invidious: cleanup, allow for easy scaling and load balancing, add http3-ytproxy
Date: Tue, 07 Nov 2023 16:03:10 +0000
Message-ID: <265857.rc1385169644@nixpkgs.nixlore.dev>
In-Reply-To: <265857.rc1384709892@nixpkgs.nixlore.dev>
References: <265857@nixpkgs.nixlore.dev> <265857.rc1384709892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265857#discussion_r1385169644
X-GitHub-Login: 999eagle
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

I've changed this now to run with the default PostgreSQL 15 and using an init script.
