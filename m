From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/incus: init module and tests
Date: Sun, 22 Oct 2023 20:48:49 +0000
Message-ID: <262347.rc1367967517@nixpkgs.nixlore.dev>
In-Reply-To: <262347.patch.f12af77bd8af@nixpkgs.nixlore.dev>
References: <262347@nixpkgs.nixlore.dev> <262347.patch.f12af77bd8af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262347#discussion_r1367967517
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/incus/container.nix b/nixos/tests/incus/container.nix
> @@ -0,0 +1,113 @@
> [...]
> +            retry(instance_is_up)
> +
> +        assert (
> +            "MemTotal:         125000 kB"
> +            == machine.succeed("incus exec container grep -- MemTotal /proc/meminfo").strip()
> +        )
> +
> +        machine.succeed("incus delete -f container")

If you end up making the CPU and memory section into their own subtests, just make sure this line doesn't accidentally end up as part of the memory test.
