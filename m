From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dnf-plugins-core: init at 4.4.3
Date: Wed, 13 Dec 2023 22:33:47 +0000
Message-ID: <272997.rc1425954725@nixpkgs.nixlore.dev>
In-Reply-To: <272997.rc1421812860@nixpkgs.nixlore.dev>
References: <272997@nixpkgs.nixlore.dev> <272997.rc1421812860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272997#discussion_r1425954725
X-GitHub-Login: katexochen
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

I couldn't get this running with symlinks, it keeps failing with permission errors:

```
post-installation fixup
chmod: changing permissions of '/nix/store/9mvni7wqni9q6nv5cff32w9njz679xl8-dnf4-4.18.2': Operation not permitted
chmod: changing permissions of '/nix/store/9mvni7wqni9q6nv5cff32w9njz679xl8-dnf4-4.18.2/lib': Operation not permitted
chmod: changing permissions of '/nix/store/9mvni7wqni9q6nv5cff32w9njz679xl8-dnf4-4.18.2/lib/systemd': Operation not permitted
chmod: changing permissions of '/nix/store/9mvni7wqni9q6nv5cff32w9njz679xl8-dnf4-4.18.2/lib/systemd/system': Operation not permitted
....
```
