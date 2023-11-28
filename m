From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/invidious: cleanup, allow for easy scaling and load balancing, add http3-ytproxy
Date: Tue, 28 Nov 2023 13:38:29 +0000
Message-ID: <265857.rc1407778847@nixpkgs.nixlore.dev>
In-Reply-To: <265857.rc1407722285@nixpkgs.nixlore.dev>
References: <265857@nixpkgs.nixlore.dev> <265857.rc1407722285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265857#discussion_r1407778847
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/invidious.nix b/nixos/tests/invidious.nix
> @@ -5,48 +5,72 @@ import ./make-test-python.nix ({ pkgs, ... }: {
> [...]
> -      enable = true;
> +  nodes = {
> +    postgres-tcp = { config, pkgs, ... }: {
> +      services.postgresql = {
> +        enable = true;
> +        initialScript = pkgs.writeText "init-postgres-with-password" ''
> +          CREATE USER invidious WITH PASSWORD 'correct horse battery staple';
> +          CREATE DATABASE invidious WITH OWNER invidious;

I'm not really sure why we're testing PostgreSQL over TCP to be honest. I think the test was originally meant to test the password file which requires TCP instead of a unix socket.
I moved this to a separate VM so the test runs a bit faster as the secondary VM can start PostgreSQL while the first VM runs the different nginx tests.
