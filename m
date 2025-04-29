From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/direnv: fix silent option... again
Date: Tue, 29 Apr 2025 01:06:48 +0000
Message-ID: <402399.c2837157993@nixpkgs.nixlore.dev>
In-Reply-To: <402399@nixpkgs.nixlore.dev>
References: <402399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402399#issuecomment-2837157993
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I see the problem.
You wrapped the `direnv` that gets added to `environment.systemPackages` - but `config.programs.direnv.package` is used in multiple places, _including the shell hook_.

So now there's two direnvs floating around, the shell hook is unwrapped but the direnv on `PATH` is wrapped. Actually it's surprising it even worked before.

Rather than overriding `cfg.package` in-place, we should have a `finalPackage` (perhaps even exposed as a readonly option) that's set to the overridden `cfg.package`, then use that throughout the direnv module. (Or the baseline package expression should add the wrapper. Not sure if that's detrimental for non-NixOS users? But it'd save the `finalPackage` boilerplate.)
