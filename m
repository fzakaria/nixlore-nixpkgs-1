From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.root: add Python package for root
Date: Sun, 22 Jun 2025 14:11:16 +0000
Message-ID: <418688.rc2160360992@nixpkgs.nixlore.dev>
In-Reply-To: <418688.patch.6d046b620a18@nixpkgs.nixlore.dev>
References: <418688@nixpkgs.nixlore.dev> <418688.patch.6d046b620a18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418688#discussion_r2160360992
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/root/default.nix b/pkgs/development/python-modules/root/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  # ROOT builds the C++ libraries and CPython extensions in one package. We
> +  # therefore need to override the root package to build against the requested
> +  # Python version.
> +  unwrapped = pkgs.root.override { python3 = python; };
> +
> +  # Properties like pname, version, and meta are taken from the main ROOT package
> +  pname = unwrapped.name;
> +  version = unwrapped.version;

```suggestion
  inherit (unwrapped) name version;
```
