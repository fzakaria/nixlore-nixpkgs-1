From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/caddy: validate config on build by default
Date: Sat, 15 Feb 2025 00:15:51 +0000
Message-ID: <380894.rc1956938517@nixpkgs.nixlore.dev>
In-Reply-To: <380894.patch.baf722f18d41@nixpkgs.nixlore.dev>
References: <380894@nixpkgs.nixlore.dev> <380894.patch.baf722f18d41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380894#discussion_r1956938517
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/caddy.nix b/nixos/tests/caddy.nix
> @@ -150,6 +161,11 @@ import ./make-test-python.nix (
>              )
>              webserver.wait_for_open_port(80)
>              webserver.succeed("curl http://localhost | grep caddy")
> +
> +        with subtest("invalid config fails build when validation is enforced"):

```suggestion
        with subtest("invalid config fails to switch to, as validation was not enforced"):
```
