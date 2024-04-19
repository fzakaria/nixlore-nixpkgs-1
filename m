From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nh: coerce flake option to string
Date: Fri, 19 Apr 2024 13:11:23 +0000
Message-ID: <305004.c2066548415@nixpkgs.nixlore.dev>
In-Reply-To: <305004@nixpkgs.nixlore.dev>
References: <305004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305004#issuecomment-2066548415
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What viper is saying is that `options.environment.variables.apply` is implemented as so:
https://github.com/NixOS/nixpkgs/blob/9d7339877a6d615fad1a0dd488e9d2dc7197fa63/nixos/modules/config/shells-environment.nix#L46

So rather than providing a path (which will undergo string interpolation thereby getting copied to the store), provide the string directly.

In other words, if you set `programs.nh.flake = "/etc/nixos";` the PR should not be necessary. And we should not set `apply` directly as it would be more surprising to behave differently from other envvars.
