From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppman: init at 0.5.7
Date: Sat, 21 Jun 2025 15:16:37 +0000
Message-ID: <311178.rc2160062597@nixpkgs.nixlore.dev>
In-Reply-To: <311178.patch.b37cdd336596@nixpkgs.nixlore.dev>
References: <311178@nixpkgs.nixlore.dev> <311178.patch.b37cdd336596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311178#discussion_r2160062597
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cppman/package.nix b/pkgs/by-name/cp/cppman/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    repo = "cppman";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-dqLYYYIqcAdhcn2iRXv7YmYrJAM4w8H57Lu0B2p54cM=";
> +  };
> +
> +  nativeBuildInputs = [
> +    python3Packages.setuptools
> +    python3Packages.wheel

Fix the error `ModuleNotFoundError: No module named 'distutils'`:

```suggestion
    python3Packages.wheel
    python3Packages.distutils
```
