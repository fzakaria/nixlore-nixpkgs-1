From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cypari: init at 2.5.5
Date: Wed, 28 May 2025 18:11:08 +0000
Message-ID: <411812.rc2112482685@nixpkgs.nixlore.dev>
In-Reply-To: <411812.patch.f92ec9fd150f@nixpkgs.nixlore.dev>
References: <411812@nixpkgs.nixlore.dev> <411812.patch.f92ec9fd150f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411812#discussion_r2112482685
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cypari/default.nix b/pkgs/development/python-modules/cypari/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    url = "https://ftp.gnu.org/gnu/gmp/${gmpVersion}.tar.bz2";
> +    hash = "sha256-rCghGnz7YJuuLiyNYFjWbI/pZDT3QM9v4uR7AA0cIMs=";
> +  };
> +
> +  NIX_LDFLAGS = "-lc";
> +
> +  postPatch = ''
> +    substituteInPlace ./setup.py --replace "/bin/bash" "${bash}/bin/bash"

```suggestion
    substituteInPlace ./setup.py --replace "/bin/bash" "${lib.getExe bash}"
```
and use `buildPackages` if needed
