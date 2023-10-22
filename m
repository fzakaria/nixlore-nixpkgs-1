From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/incus: init module and tests
Date: Sun, 22 Oct 2023 20:36:27 +0000
Message-ID: <262347.rc1367965957@nixpkgs.nixlore.dev>
In-Reply-To: <262347.patch.f12af77bd8af@nixpkgs.nixlore.dev>
References: <262347@nixpkgs.nixlore.dev> <262347.patch.f12af77bd8af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262347#discussion_r1367965957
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
> +            "MemTotal:          62500 kB"
> +            == machine.succeed("incus exec container grep -- MemTotal /proc/meminfo").strip()
> +        )

Let's add a bit more fault tolerance, and not test the indentation

```suggestion
        meminfo = machine.succeed("incus exec container grep -- MemTotal /proc/meminfo").strip()
        meminfo_bytes = " ".join(meminfo.split(' ')[-2:])
        assert meminfo_bytes == "62500 kB", "Wrong amount of memory reported from /proc/meminfo"
```
