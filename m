From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dnf-plugins-core: init at 4.4.3
Date: Sun, 10 Dec 2023 20:39:15 +0000
Message-ID: <272997.rc1421812860@nixpkgs.nixlore.dev>
In-Reply-To: <272997.patch.d3ecf9002efc@nixpkgs.nixlore.dev>
References: <272997@nixpkgs.nixlore.dev> <272997.patch.d3ecf9002efc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272997#discussion_r1421812860
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dnf4/wrapper.nix b/pkgs/development/python-modules/dnf4/wrapper.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out
> +    cp -R ${dnf4-unwrapped}/* $out/
> +    mkdir -p $py
> +    cp -R ${dnf4-unwrapped.py}/* $py/
> +    mkdir -p $man
> +    cp -R ${dnf4-unwrapped.man}/* $man/

```suggestion
    mkdir -p $out $py $man
    cp -R ${dnf4-unwrapped}/* $out/
    cp -R ${dnf4-unwrapped.py}/* $py/
    cp -R ${dnf4-unwrapped.man}/* $man/
```
also we should symlink instead
