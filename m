From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/incus: init module and tests
Date: Sat, 28 Oct 2023 14:17:05 +0000
Message-ID: <262347.rc1375260900@nixpkgs.nixlore.dev>
In-Reply-To: <262347.patch.f12af77bd8af@nixpkgs.nixlore.dev>
References: <262347@nixpkgs.nixlore.dev> <262347.patch.f12af77bd8af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262347#discussion_r1375260900
X-GitHub-Login: h7x4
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

We already had this discussion, but I'll just leave this suggestion here.

```suggestion
    with subtest("Container is able to launch"):
        machine.succeed("incus launch nixos container")
        with machine.nested("Waiting for instance to start and be usable"):
            retry(instance_is_up)
            
    with subtest("Container CPU limits can be managed"):
        machine.succeed("incus config set container limits.cpu 1")
        # give container a chance to apply new resource limit
        machine.sleep(1)
        cpuinfo = machine.succeed("incus exec container grep -- -c ^processor /proc/cpuinfo").strip()
        assert cpuinfo == "1", f"Wrong number of CPUs reported from /proc/cpuinfo, want: 1, got: {cpuinfo}"

        machine.succeed("incus config set container limits.cpu 2")
        machine.sleep(1)
        cpuinfo = machine.succeed("incus exec container grep -- -c ^processor /proc/cpuinfo").strip()
        assert cpuinfo == "2", f"Wrong number of CPUs reported from /proc/cpuinfo, want: 2, got: {cpuinfo}"
        
    with subtest("Container memory limits can be managed"):
        machine.succeed("incus config set container limits.memory 64MB")
        machine.sleep(1)
        meminfo = machine.succeed("incus exec container grep -- MemTotal /proc/meminfo").strip()
        meminfo_bytes = " ".join(meminfo.split(' ')[-2:])
        assert meminfo_bytes == "62500 kB", f"Wrong amount of memory reported from /proc/meminfo, want: '62500 kB', got: '{meminfo_bytes}'"

        machine.succeed("incus config set container limits.memory 128MB")
        machine.sleep(1)
        meminfo = machine.succeed("incus exec container grep -- MemTotal /proc/meminfo").strip()
        meminfo_bytes = " ".join(meminfo.split(' ')[-2:])
        assert meminfo_bytes == "125000 kB", f"Wrong amount of memory reported from /proc/meminfo, want: '62500 kB', got: '{meminfo_bytes}'"

    machine.succeed("incus delete -f container")
```
