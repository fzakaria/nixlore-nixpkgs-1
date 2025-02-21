From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use containers for NixOS tests?
Date: Fri, 21 Feb 2025 11:43:35 +0000
Message-ID: <350899.c2674333203@nixpkgs.nixlore.dev>
In-Reply-To: <350899@nixpkgs.nixlore.dev>
References: <350899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350899#issuecomment-2674333203
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> simply bind-mount the `/nix/store/` into the container.

The store in the sandbox is not a fully accessible store with a daemon and all that, so this only works for tests that do not perform any builds. That's most of them though.

> Why do we use VMs to run NixOS tests when we could (in theory) start ourself a systemd with NixOS inside of a namespace?

- We didn't have namespace support in the sandbox initially
- The use cases you already mentioned

> systems that do not allow nested VMs (i.e. macOS).

This can also be solved by running the test framework on the host, which is implemented for macOS when using `runTest`/`runTestOn` (NixOS) or the entrypoints documented in the NixOS manual (external projects)
BSD host support could be added with a few lines at most, I think.

------

> need to do it without the nested systemd needing to interact with the host system's systemd which I believe systemd-nspawn requires

I don't how big the surface area with `systemd-nspawn` actually is, but I'd recommend to at least look into creating the container directly with a runtime like `bubblewrap` or one of the OCI runtimes like `crun` or `runc`.
`systemd` likes to do its own opinionated thing, which can be good, but probably not a great fit. Also getting `systemd` to play nice with containers once doesn't mean much; Arion + NixOS used to work on Docker, but we all had to switch to Podman a couple of years ago.

------

The test framework is kind of modular, so you might be able to achieve quite a bit by swapping out modules in `nixos/lib/testing`, but this will also need a counterpart in the test driver. For one, the backdoor implementation will have to be different for this kind of test.

cc test driver maintainer @tfc
