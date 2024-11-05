From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.flax: 0.9.0 -> 0.10.1
Date: Tue, 05 Nov 2024 22:00:42 +0000
Message-ID: <353862.rc1830057280@nixpkgs.nixlore.dev>
In-Reply-To: <353862.rc1829611001@nixpkgs.nixlore.dev>
References: <353862@nixpkgs.nixlore.dev> <353862.rc1829611001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353862#discussion_r1830057280
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flaxlib/default.nix b/pkgs/development/python-modules/flaxlib/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "flaxlib";
> +  version = "0.0.1a1";
> +  pyproject = true;
> +
> +  inherit (flax) src;

```
nix-update flax # does not --build by default
nix-build . -A flax.src # src is essentially a passthru
nix-update flaxlib --version="$(tomlq <result/Cargo.toml .something.version)" --commit
```
might do the trick
