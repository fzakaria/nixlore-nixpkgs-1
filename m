From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow specifying specialArgs from nixos-rebuild?
Date: Wed, 05 Feb 2025 17:24:41 +0000
Message-ID: <323717.c2637566403@nixpkgs.nixlore.dev>
In-Reply-To: <323717@nixpkgs.nixlore.dev>
References: <323717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323717#issuecomment-2637566403
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To distill what I think is missing - I don't think we necessarily need a mechanism to pass arguments from the command line, but really perhaps just a way to pass the _output_ of `eval-config.nix` to `nixos-rebuild`, which is currently not possible.

As of #320462, this is now possible! `nixos-rebuild` now has `-A`, and we can write a `default.nix` which exposes multiple configurations as built by `eval-config.nix`. I think this is roughly equivalent to multiple flake outputs.

> Those reliances on environment variables were a massive mistake (possibly nix's biggest design mistake out of the ones that still exist), 

That's 1 out of 3.

> and flakes are meant to address that source of impurity by ignoring envvars entirely.

Flakes need to be pure in order to allow memoizing Nix evaluation (i.e. if we point Nix at a GitHub repository containing a Nix recipe, if it knows it built a Git commit of that repository it can skip parsing even the Nix files inside that repository). What is the equivalent purity requirement for NixOS?
