From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tigerbeetle: init at 0.14.171
Date: Thu, 21 Dec 2023 14:20:21 +0000
Message-ID: <275556.rc1434136234@nixpkgs.nixlore.dev>
In-Reply-To: <275556.patch.b706fece0120@nixpkgs.nixlore.dev>
References: <275556@nixpkgs.nixlore.dev> <275556.patch.b706fece0120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275556#discussion_r1434136234
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tigerbeetle/package.nix b/pkgs/by-name/ti/tigerbeetle/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  version = "0.14.171";
> +
> +  src = fetchFromGitHub {
> +    owner = "tigerbeetle";
> +    repo = "tigerbeetle";
> +    rev = "refs/tags/${finalAttrs.version}";
> +    hash = "sha256-llcAR1xWNhbG27ph757ivK1ReU0RYB7amiZzkFchGGY=";
> +    leaveDotGit = true;

```suggestion
```
`leaveDotGit` can not be used in derivations as the contents under .git can change making the hash invalid, which it now is.
```console
error: hash mismatch in fixed-output derivation '/nix/store/y7ryjr3bxgydxgvddjr5xg8lffdaj5xp-source.drv':
         specified: sha256-llcAR1xWNhbG27ph757ivK1ReU0RYB7amiZzkFchGGY=
            got:    sha256-Khr8in580lFwpqxYdQfDvp4IaRlVeFvyRn5TMjbB3aw=
```
