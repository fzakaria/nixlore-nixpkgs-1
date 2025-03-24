From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/alist: init
Date: Mon, 24 Mar 2025 04:07:04 +0000
Message-ID: <355716.rc2009427430@nixpkgs.nixlore.dev>
In-Reply-To: <355716.rc2009255478@nixpkgs.nixlore.dev>
References: <355716@nixpkgs.nixlore.dev> <355716.rc2009255478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355716#discussion_r2009427430
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/alist.nix b/nixos/tests/alist.nix
> @@ -0,0 +1,128 @@
> [...]
> +    machine.wait_for_unit("alist.service")
> +
> +    # Test mutableConfig
> +    with subtest("mutableConfig"):
> +        machine.succeed("systemctl stop alist")
> +        machine.succeed("""
> +            echo '{"scheme": {"force_https": true}}' > /var/lib/alist/config.json
> +        """)

Could you please provide some explanation? I'm not quite sure how `systemd-tmpfiles` is related here.

The reason we're writing to `/var/lib/alist/config.json` is to forcibly overwrite the previously generated config file and set a specific option in it. This is to test whether, with `mutableConfig` enabled, the script in `preStart` can make the previous settings persist.
