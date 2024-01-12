From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tests.cuda: inherit the ready cudaPackages_XX.cuda-samples
Date: Fri, 12 Jan 2024 06:02:28 +0000
Message-ID: <280386.c1888484533@nixpkgs.nixlore.dev>
In-Reply-To: <280386@nixpkgs.nixlore.dev>
References: <280386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280386#issuecomment-1888484533
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few things from the build summary above:

- Darwin skips them, which is good
- Jetson on `aarch64-linux` failure likely caused by output being unavailable on the Jetson devices -- need to confirm
- Unrelated to this PR other than the build errors for Saxpy when cudaSupport is false made me think to create the issue #280431

@SomeoneSerge the only thing concerning to me is the eval error for `aarch64-linux` targeting Jetson. Once that's fixed I'm fine with merging this as a hot fix for tests eval. Thoughts?

EDIT:

I'm actually not sure what's causing the evaluation failure with `nixpkgs-review` for Jetson on `aarch64-linux`. I was able to build all of `dev` output of all supported versions of `libcublas` without issue with this config

```nix
{
      allowUnfree = true;
      allowBroken = false;
      cudaSupport = true;
      cudaCapabilities = [ "7.5" ];
}
```

using

```console
nom build --impure .#cudaPackages_{11_{4..8},12_{0..3}}.libcublas.dev --no-link
```
