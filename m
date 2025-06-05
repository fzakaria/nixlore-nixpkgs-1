From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/man-db: build cache per package
Date: Thu, 05 Jun 2025 15:41:32 +0000
Message-ID: <414076.rc2129153345@nixpkgs.nixlore.dev>
In-Reply-To: <414076.patch.5a60010f3893@nixpkgs.nixlore.dev>
References: <414076@nixpkgs.nixlore.dev> <414076.patch.5a60010f3893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414076#discussion_r2129153345
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/man-db.nix b/nixos/modules/misc/man-db.nix
> @@ -7,6 +7,67 @@
> [...]
> +          preferLocalBuild = true;
> +        }
> +        // lib.optionalAttrs (package ? meta.priority) { meta.priority = package.meta.priority; }
> +      )
> +      ''
> +        mkdir -p $out
> +        if [ -d $package/share/man ]; then
> +          echo "MANDB_MAP $package/share/man $out" > man.conf

Why not:

```suggestion
          nativeBuildInputs = [
            cfg.package
            pkgs.findutils
          ];
          preferLocalBuild = true;
        }
        // lib.optionalAttrs (package ? meta.priority) { meta.priority = package.meta.priority; }
      )
      ''
        mkdir -p $out
        if [ -d $package/share/man ]; then
          echo "MANDB_MAP ${package}/share/man $out" > man.conf
```
