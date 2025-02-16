From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/acme: Refactor test suite
Date: Sun, 16 Feb 2025 16:22:28 +0000
Message-ID: <378705.rc1957363165@nixpkgs.nixlore.dev>
In-Reply-To: <378705.patch.229640ed3a1d@nixpkgs.nixlore.dev>
References: <378705@nixpkgs.nixlore.dev> <378705.patch.229640ed3a1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378705#discussion_r1957363165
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

I didn't look into this deeply, but it looks like a race to me since it's not waiting for `acme-{cert}.service` to finish before computing the hash again.  
Should we change it for `systemctl start --wait` or add a `wait_for_unit(f"acme-finished-{cert}.target")`?

There's other places that might need to be updated too, just search for `systemctl start`.
