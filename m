From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/incus: init module and tests
Date: Sun, 22 Oct 2023 20:29:31 +0000
Message-ID: <262347.rc1367965196@nixpkgs.nixlore.dev>
In-Reply-To: <262347.patch.f12af77bd8af@nixpkgs.nixlore.dev>
References: <262347@nixpkgs.nixlore.dev> <262347.patch.f12af77bd8af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262347#discussion_r1367965196
X-GitHub-Login: h7x4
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

Not really a big deal, but maybe it would be better to split this up, to make it a bit easier to read? We could add error messages as well.

```suggestion
        cpuinfo = machine.succeed("incus exec container grep -- -c ^processor /proc/cpuinfo").strip()
        assert cpuinfo == "1", "Wrong number of CPUs reported from /proc/cpuinfo"
```
