From: "callahad" <callahad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling `hardware.sane.dsseries.enable` prompts for wrong package name for unfree predicate
Date: Wed, 10 Apr 2024 14:52:42 +0000
Message-ID: <303116.c2047773300@nixpkgs.nixlore.dev>
In-Reply-To: <303116@nixpkgs.nixlore.dev>
References: <303116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303116#issuecomment-2047773300
X-GitHub-Login: callahad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix would be in [pkgs/stdenv/generic/check-meta.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/check-meta.nix).

It looks like the error message for `permittedInsecurePackages` is likely to be similarly incorrect.

The locally defined `getName` function returns, in order of preference: `${pkg.name}`, then `${pkg.pname}-${pkg.version}`:

https://github.com/NixOS/nixpkgs/blob/11486e15b5ae0e89b12efce6214fd4602ea4de49/pkgs/stdenv/generic/check-meta.nix#L49

But `lib.getName` functions differently, preferring `${pkg.pname}` and falling back to `builtins.parseDrvName` which itself extracts the equivalent of `pname`

https://github.com/NixOS/nixpkgs/blob/e53c564e26256144addbb7ee40d2b695e1e4a8eb/lib/strings.nix#L729-L734
