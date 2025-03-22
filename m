From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] postgresql: provide PL/Perl, PL/Python and PL/Tcl as packages
Date: Sat, 22 Mar 2025 08:03:37 +0000
Message-ID: <385859.rc2008707786@nixpkgs.nixlore.dev>
In-Reply-To: <385859.patch.527713c1dbac@nixpkgs.nixlore.dev>
References: <385859@nixpkgs.nixlore.dev> <385859.patch.527713c1dbac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385859#discussion_r2008707786
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2505.section.md b/doc/release-notes/rl-2505.section.md
> @@ -25,6 +25,8 @@
>    The `nixLog` function, which logs unconditionally, was also re-introduced and modified to prefix messages with the function name of the caller.
>    For more information, [see this PR](https://github.com/NixOS/nixpkgs/pull/370742).
>  
> +- `postgresql`'s `pythonSupport` argument has been changed. It is now enabled by default, but to use PL/Python the extension needs to be added explicitly with `postgresql.withPackages`. If you were using `postgresql.override { pythonSupport = true; }` before, change it to `postgresql.withPackages (ps: [ ps.plpython3 ])`. The same applies to `perlSupport`/`plperl` and `tclSupport`/`pltcl` respectively.

fwiw I think this should also be mentioned in the postgres section of the nixos manual.
