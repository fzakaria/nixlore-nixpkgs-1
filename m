From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scons: use github instead of sourceforge
Date: Wed, 13 Dec 2023 20:37:56 +0000
Message-ID: <270997.rc1425860001@nixpkgs.nixlore.dev>
In-Reply-To: <270997.patch.2d13423feb19@nixpkgs.nixlore.dev>
References: <270997@nixpkgs.nixlore.dev> <270997.patch.2d13423feb19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270997#discussion_r1425860001
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/scons/4.1.0.nix b/pkgs/development/tools/build-managers/scons/4.1.0.nix
> @@ -1,25 +1,32 @@
> [...]
> +    python scripts/scons.py
>    '';
>  
>    postInstall = ''
> -    mkdir -p "$out/share/man/man1"
> -    mv "$out/"*.1 "$out/share/man/man1/"
> +    mkdir -pv "$man/share/man/man1"
> +    mv -v "$out/"*.1 "$man/share/man/man1/"

```suggestion
    installManPage $out/*.1
```
