From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/incus: init module and tests
Date: Wed, 25 Oct 2023 18:06:05 +0000
Message-ID: <262347.rc1372137394@nixpkgs.nixlore.dev>
In-Reply-To: <262347.rc1367967517@nixpkgs.nixlore.dev>
References: <262347@nixpkgs.nixlore.dev> <262347.rc1367967517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262347#discussion_r1372137394
X-GitHub-Login: adamcstephens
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

No, I don't mind at all. Maybe I wasn't clear, but I thought I understood your suggestion here.

I opted to not make the CPU and memory tests separate subtests, so it wasn't necessary to create and delete multiple containers. Or am I missing something else?
