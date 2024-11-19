From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos-option: cleanup and linting
Date: Tue, 19 Nov 2024 00:29:49 +0000
Message-ID: <355748.c2484457290@nixpkgs.nixlore.dev>
In-Reply-To: <355748@nixpkgs.nixlore.dev>
References: <355748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355748#issuecomment-2484457290
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  It should be also easier to support flakes with this approach btw. No need to fiddle with builtins.getFlake.

Right, but `builtins.getFlake` being broken garbage (due to a shockingly small number of actual bugs; it really mostly is the way it handles git repos being completely different to the CLI) is a huge ecosystem-wide tooling problem that makes *every* tool including colmena and every other tool that does not link to Nix busted for flakes. It is much more worthwhile to fix *that*.

Unrelatedly, nixos-option has been causing wasted closure size and annoyance to Lix users since the inception of Lix (and wasted closure size for CppNix users for even longer because nixos-option is unmaintained and usually pinned to some old CppNix version it builds with), while being fragile code by virtue of linking to the CppNix API *and* being maintained in nixpkgs where the tooling support for hosting a C++ project is not great and where there are very few maintainers for in-tree C++, which is why it is in the poor state you found it in.

I am saying this as the person who has done multiple fixes to nixos-option because they needed doing, including the one that was urgently done so that Nix 2.16 (or something like that) could be properly dropped in January when the fod corruption security bug happened.

The C++ `nixos-option` just needs to be eliminated. It is a maintenance liability. Adding linting or improving the build system is not going to dodge the root cause which is that it is linking to a Nix's unstable C++ API and being C++ code in the nixpkgs tree to begin with, something which will never change without it being rewritten to use the CLI.

> Looks like the other pull request is still not finished as well. What's you ETA on that?

I don't know. I know that it was at one point in a perfectly mergeable state right before flakes support was being added, introducing a bunch of lack of clarity as to what was the right approach. It could probably have the flake support removed in an hour of concerted effort and be simply merged.
