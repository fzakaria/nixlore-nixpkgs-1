From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autoPatchPkgConfigHook: init
Date: Tue, 15 Apr 2025 22:04:35 +0000
Message-ID: <394610.c2807630744@nixpkgs.nixlore.dev>
In-Reply-To: <394610@nixpkgs.nixlore.dev>
References: <394610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394610#issuecomment-2807630744
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've managed to build my system atop of #394607, but I had to make some chanages:

- I've removed dependency on `findutils` to simplify bootstrap. It's replaced by   more specific globbing which I think covers all the places where the `.pc` files may be placed.

- The hook relies on `PKG_CONFIG_PATH` being populated which is done by   `pkg-config-wrapper`. I added `pkg-config` as a dummy propagated build input   until switch to `pkgconf` is complete. After the switch, `pkgconf` can be   propagated and used directly by the hook to avoid passing the binary as a   parameter.

- When building libreoffice, I've hit "output '\[...\]' is not allowed to refer   to the following paths" error due to the `disallowedRequisites` present in   this derivation. I suspect that after making the `.pc` requires absolute they   are picked as direct dependencies for some derivations. Since `.pc` files are   sometimes present in the `out` output instead of the `dev` output the   libreoffice picks them up as transitive deps and that's why the error occurs. I've   [worked around](https://github.com/NixOS/nixpkgs/pull/394607/commits/29ff29542a6873b6ae473f9da83c17586ef9f4b3) this by switching from `disallowedReferences` to `disallowedReferences` which   only checks the package itself and does not recurse into deps.

- The bootstrap for linux only involved special casing for `fetchurl` which is   localized to few overrides in `top-level/all-packages`. However, the darwin   process is a bit more involved due to code signing – [my attempt](https://github.com/NixOS/nixpkgs/pull/394607/commits/0e1e0870d259f2a9807aa0a07661037bb81cbc83) at fixing it is spread across several files. Is there a better way to do it?
