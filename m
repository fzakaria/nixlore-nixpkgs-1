From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/taler: update modules; fix tests
Date: Sun, 01 Jun 2025 01:59:45 +0000
Message-ID: <412297.rc2118568616@nixpkgs.nixlore.dev>
In-Reply-To: <412297.patch.ea4e01bd4c60@nixpkgs.nixlore.dev>
References: <412297@nixpkgs.nixlore.dev> <412297.patch.ea4e01bd4c60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412297#discussion_r2118568616
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/taler/tests/basic.nix b/nixos/tests/taler/tests/basic.nix
> @@ -173,11 +189,16 @@ import ../../make-test-python.nix (
>  
>              # Accept & confirm withdrawal
>              with subtest("Accept & confirm withdrawal"):
> -                wallet_cli(f"withdraw accept-uri {withdrawal["taler_withdraw_uri"]} --exchange http://exchange:8081/")
> +                # the withdrawal can only be confirmed if this is executed twice, for some reason
> +                for i in range(2):
> +                    wallet_cli(f"withdraw accept-uri {withdrawal["taler_withdraw_uri"]} --exchange 'http://exchange:8081/'")
> +                    client.sleep(5) # needs some time to process things

Strange. This feels like a potential bug that needs looking into.
