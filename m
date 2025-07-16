From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] xfox: init at 1.0.0
Date: Wed, 16 Jul 2025 06:20:28 +0000
Message-ID: <425528.rc2209372458@nixpkgs.nixlore.dev>
In-Reply-To: <425528.patch.46a04bef6bce@nixpkgs.nixlore.dev>
References: <425528@nixpkgs.nixlore.dev> <425528.patch.46a04bef6bce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425528#discussion_r2209372458
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xf/xfox/package.nix b/pkgs/by-name/xf/xfox/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    tag = "v${version}";
> +    sha256 = "sha256-gbcJ02ZaPqiCo0VHnVOYzrWR00dQXgKavFTgP+6rS34=";
> +  };
> +  propagatedBuildInputs = [
> +    python3Packages.evdev
> +    python3Packages.libevdev
> +    python3Packages.setuptools
> +  ];

1. `setuptools` (or any other Python builder) is supposed to be executed, thus it should go to `build-system` (same as `nativeBuildInputs`, but for Python packages)
2. and inputs in Pyproject recipes are called `build-system` and `dependencies` (instead of `nativeBuildInputs` and `propagatedBuildInputs`), just like in `pyproject.toml`. The original attrs can be used for non-Python dependencies tho, like Pandoc to generate manpages or some setup hook from Nixpkgs
```suggestion
  build-system = [ python3Packages.setuptools ];
  dependencies = [
    python3Packages.evdev
    python3Packages.libevdev
  ];
```
(if for some reason you `import setuptools` somewhere in your code, you can add it back to `dependencies`)
