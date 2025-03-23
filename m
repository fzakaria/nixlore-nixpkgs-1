From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/alist: init
Date: Sun, 23 Mar 2025 21:01:30 +0000
Message-ID: <355716.rc2009255668@nixpkgs.nixlore.dev>
In-Reply-To: <355716.patch.bf5eb535c367@nixpkgs.nixlore.dev>
References: <355716@nixpkgs.nixlore.dev> <355716.patch.bf5eb535c367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355716#discussion_r2009255668
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/alist.nix b/nixos/tests/alist.nix
> @@ -0,0 +1,128 @@
> [...]
> +        machine.succeed("""
> +            echo '{"scheme": {"force_https": true}}' > /var/lib/alist/config.json
> +        """)
> +        machine.succeed("systemctl start alist")
> +        machine.wait_for_unit("alist.service")
> +        # Verify
> +        result = json.loads(machine.succeed("cat /var/lib/alist/config.json"))
> +        assert result['scheme']['force_https'] is True

Can this be overwriten?
