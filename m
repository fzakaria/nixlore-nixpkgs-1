From: "SamueleFacenda" <SamueleFacenda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: using cuda-maintainers cache in a flake
Date: Thu, 26 Sep 2024 15:02:25 +0000
Message-ID: <343816.c2377230546@nixpkgs.nixlore.dev>
In-Reply-To: <343816@nixpkgs.nixlore.dev>
References: <343816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343816#issuecomment-2377230546
X-GitHub-Login: SamueleFacenda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can now probably use nix community cachix, checking [nix community's hydra instance](https://hydra.nix-community.org/jobset/nixpkgs/cuda-stable). But not all the packages built there are available in cachix (from cuda-stable).
For example:
- [python opencv](https://hydra.nix-community.org/build/1083005#tabs-summary) is available: `curl https://nix-community.cachix.org/vpwdgsqh3ixd20hfaa1zrc9lr2jc2wkl.narinfo` outputs the narinfo.
- [tensorflow](https://hydra.nix-community.org/build/1082826) gives 404 on cachix: `curl https://nix-community.cachix.org/9a5mdcn70zppn34mrc19hi0rxs7n4yyx.narinfo`.

I don't know why, maybe @zowoq knows better what's going on.

And to have cache for me using nixpkgs with `cudaSupport = true` is working (with nix-community cache):
```       
pkgs = (import nixpkgs {
  config.allowUnfree = true;
  config.cudaSupport = true;
  inherit system;
});
```
You can see this pull SomeoneSerge/nixpkgs-cuda-ci#33 that explains something.
