From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/incus: init module and tests
Date: Wed, 25 Oct 2023 18:29:05 +0000
Message-ID: <262347.rc1372165108@nixpkgs.nixlore.dev>
In-Reply-To: <262347.rc1367967517@nixpkgs.nixlore.dev>
References: <262347@nixpkgs.nixlore.dev> <262347.rc1367967517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262347#discussion_r1372165108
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

Regarding the node-wide resource changes? They seem fine, although I haven't run the tests myself yet

AFAIK, the only difference with the subtests would be that if the memory part or cpu part fails, instead of saying `subtest failed: Container resources are correctly applied`, it could say something more specific like `subtest failed: should be able to set set limits.cpu`, followed by a stacktrace. And of course, the fact that it acts as sort of substitute for the comments.
