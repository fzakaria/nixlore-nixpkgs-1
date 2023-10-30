From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/incus: init module and tests
Date: Mon, 30 Oct 2023 00:36:14 +0000
Message-ID: <262347.rc1375561685@nixpkgs.nixlore.dev>
In-Reply-To: <262347.rc1375260900@nixpkgs.nixlore.dev>
References: <262347@nixpkgs.nixlore.dev> <262347.rc1375260900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262347#discussion_r1375561685
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/incus/container.nix b/nixos/tests/incus/container.nix
> @@ -0,0 +1,83 @@
> [...]
> +
> +        machine.succeed("incus config set container limits.memory 128MB")
> +        machine.sleep(1)
> +        meminfo = machine.succeed("incus exec container grep -- MemTotal /proc/meminfo").strip()
> +        meminfo_bytes = " ".join(meminfo.split(' ')[-2:])
> +        assert meminfo_bytes == "125000 kB", f"Wrong amount of memory reported from /proc/meminfo, want: '62500 kB', got: '{meminfo_bytes}'"
> +
> +        machine.succeed("incus delete -f container")

I broke these into some subtests, updated it to re-use the same container for all changes, and dropped the final deletion which isn't necessary at the end of the test.
