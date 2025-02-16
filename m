From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tectonic: move to by-name
Date: Sun, 16 Feb 2025 06:36:23 +0000
Message-ID: <381668.c2661279273@nixpkgs.nixlore.dev>
In-Reply-To: <381668@nixpkgs.nixlore.dev>
References: <381668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381668#issuecomment-2661279273
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just checked with `nix search . tectonic tex` on a checkout of this PR and got the same result.

`nix search` would not change because it is evaluated locally with the default `allowAliases = true`, so it would show the exact same result as before (which is good). However, it seems that the packages database on https://search.nixos.org is generated with `allowAliases = false`:

https://github.com/NixOS/nixpkgs/blob/5c6ca3c5aaba4ba12b5e18021745bc65c5999b03/pkgs/top-level/packages-config.nix#L1-L5

So the `tectonic-unwrapped` and `biber-for-tectonic` attributes would not be shown. This is indeed not very nice.

------
I just pushed some new commits experimenting for a better solution: instead of `aliases.nix`, we simply create some stub packages:
- `pkgs/by-name/te/tectonic-unwrapped` and
- `pkgs/by-name/bi/biber-for-tectonic`

and redirect them to `tectonic.{unwrapped,biber}` in their respective `package.nix`. This should resolve the issue.
