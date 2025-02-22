From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/acme: Refactor test suite
Date: Sat, 22 Feb 2025 22:26:16 +0000
Message-ID: <378705.rc1966614131@nixpkgs.nixlore.dev>
In-Reply-To: <378705.rc1957363165@nixpkgs.nixlore.dev>
References: <378705@nixpkgs.nixlore.dev> <378705.rc1957363165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378705#discussion_r1966614131
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/acme/http01-builtin.nix b/nixos/tests/acme/http01-builtin.nix
> @@ -0,0 +1,199 @@
> [...]
> +    with subtest("Check renewal behaviour"):
> +        # First, test no-op behaviour
> +        hash = builtin.succeed(f"sha256sum /var/lib/acme/{cert}/cert.pem")
> +        # old_hash will be used in the preservation tests later
> +        old_hash = hash
> +        builtin.succeed(f"systemctl start acme-{cert}.service")
> +        hash_after = builtin.succeed(f"sha256sum /var/lib/acme/{cert}/cert.pem")
> +        assert hash == hash_after, "Certificate was unexpectedly changed"

This still seems relevant, though doesn't necessarily have to be addressed in this PR since it's a pre-existing issue.
