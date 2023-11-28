From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/invidious: cleanup, allow for easy scaling and load balancing, add http3-ytproxy
Date: Tue, 28 Nov 2023 13:01:09 +0000
Message-ID: <265857.rc1407723506@nixpkgs.nixlore.dev>
In-Reply-To: <265857.patch.24e561fabca1@nixpkgs.nixlore.dev>
References: <265857@nixpkgs.nixlore.dev> <265857.patch.24e561fabca1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265857#discussion_r1407723506
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/invidious.nix b/nixos/modules/services/web-apps/invidious.nix
> @@ -10,82 +10,115 @@ let
> [...]
> +        ''
> +        # configure threads for secondary instances
> +        + lib.optionalString (scaleIndex > 0) ''
> +          configParts+=('{"channel_threads":0, "feed_threads":0}')
> +        ''
> +        # configure different ports for the instances
> +        + ''
> +          configParts+=('{"port":${toString (cfg.port + scaleIndex)}}')

Not sure if we using nix strings would be a better idea here or even possible. Maybe something for another PR.
