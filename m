From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/incus: init module and tests
Date: Wed, 25 Oct 2023 18:14:01 +0000
Message-ID: <262347.rc1372145729@nixpkgs.nixlore.dev>
In-Reply-To: <262347.rc1367967517@nixpkgs.nixlore.dev>
References: <262347@nixpkgs.nixlore.dev> <262347.rc1367967517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262347#discussion_r1372145729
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

I think the origin of my confusion is the "create and delete multiple containers" thing.

Unless I've misunderstood it completely, the subtest statement doesn't create a new test that requires you to spin up another VM, it just groups the different parts of a test under logical sections, in kind of the same way that you are grouping them with the comment titles. They even tell you which part failed if there's an error.

Please have a look at https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/test-driver/test_driver/driver.py#L88-L96
