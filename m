From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python311Packages.openai-triton
Date: Sat, 13 Apr 2024 02:23:43 +0000
Message-ID: <303759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303759
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```sh
nix build \
    --rebuild \
    --max-jobs 1 \
    --cores 1 \
    'github:NixOS/nixpkgs/1042fd8b148a9105f3c0aca3a6177fd1d9360ba5#python311Packages.openai-triton'
```
On my 20 core machine with 32 GB of RAM, the above build gets killed by the OOM killer.

It seems, that upstream triton [defaults to using `2 * cpu_count`](https://github.com/openai/triton/blob/57e974dffc903a523de8ea6c5ad6eb16d561f83b/python/setup.py#L336) (40 in my case) build jobs unless the `MAX_JOBS` environment variable is set. You can verify this by running the above command and using `ps`/`top`/`htop` to see that some of the `make`/`cmake` processes under `nix-daemon` are running with `-j40` (the exact number may be different depending on the number of cores your machine has).

I am not 100% sure what is the idiomatic nixpkgs way to fix this, but I am guessing that the `openai-triton` derivation should be changed to correctly take into account the value of the `NIX_BUILD_CORES` environment variable. I was able to successfully build triton by adding `export MAX_JOBS="$NIX_BUILD_CORES"` to `preConfigure`.

[Comments in some other files in the upstream repo](https://github.com/openai/triton/blob/57e974dffc903a523de8ea6c5ad6eb16d561f83b/.github/workflows/wheels.yml#L54) seem to indicate that for a machine with 32 GB of RAM, `MAX_JOBS=4` is an appropriate amount of jobs, so it's possible that even setting `MAX_JOBS=$NIX_BUILD_CORES` may be too many jobs by default.

For a broader discussion of this kind of issue, see my [discourse post](https://discourse.nixos.org/t/nix-build-ate-my-ram/35752). If you have any ideas/suggestion on how we can improve the situation so that stuff like this doesn't happen or gets caught earlier, please let me know. 

### Notify maintainers

@SomeoneSerge
@Madouura

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/303759
