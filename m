From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/incus: init module and tests
Date: Wed, 25 Oct 2023 15:10:47 +0000
Message-ID: <262347.rc1371933608@nixpkgs.nixlore.dev>
In-Reply-To: <262347.rc1367965196@nixpkgs.nixlore.dev>
References: <262347@nixpkgs.nixlore.dev> <262347.rc1367965196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262347#discussion_r1371933608
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/incus/container.nix b/nixos/tests/incus/container.nix
> @@ -0,0 +1,113 @@
> [...]
> +        machine.succeed("incus restart container")
> +        with machine.nested("Waiting for instance to start and be usable"):
> +            retry(instance_is_up)
> +
> +        assert (
> +            "1"
> +            == machine.succeed("incus exec container grep -- -c ^processor /proc/cpuinfo").strip()
> +        )

I've cleaned these all up. I didn't write most of this, but do agree much of this could be improved.
