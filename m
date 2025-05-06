From: "hallettj" <hallettj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim-unwrapped: attribute 'maintainers' missing
Date: Tue, 06 May 2025 18:15:19 +0000
Message-ID: <402998.c2855503732@nixpkgs.nixlore.dev>
In-Reply-To: <402998@nixpkgs.nixlore.dev>
References: <402998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402998#issuecomment-2855503732
X-GitHub-Login: hallettj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This use of the Home Manager module ends up mixing stable and unstable packages because of the way the module wraps `neovim-unwrapped`. Here's the [relevant line](https://github.com/nix-community/home-manager/blob/8a318641ac13d3bc0a53651feaee9560f9b2d89a/modules/programs/neovim.nix#L428) from the module:

```nix
wrappedNeovim' = pkgs.wrapNeovimUnstable cfg.package (
```

In the steps to reproduce in this issue `cfg.package` is set to `pkgs.unstable.neovim-unwrapped` while `pkgs.wrapNeovimUnstable` is (I'm guessing) pulling from a stable branch like 24.11. (`pkgs.wrapNeovimUnstable` is a reference to https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/neovim/wrapper.nix.) Unfortunately the Home Manager module doesn't provide a configuration option to supply a different version of `wrapNeovimUnstable` which is what you'd need to get a clean neovim build without mixing stable and unstable packages. Most of the time it doesn't matter; but in this case where there is an API transition it looks like the reported Home Manager setup will fail until upgrading to nixos 25.05 (when it comes out).

What I'm doing as a workaround is to overlay my stable pkgs with the unstable versions of both `neovim-unwrapped` and `wrapNeovimUnstable` so that Home Manager gets both from the same nixpkgs instance. But @mmirus' workaround also looks like a good option to me, especially if you don't want an overlay that might adversely affect other parts of your configuration.
