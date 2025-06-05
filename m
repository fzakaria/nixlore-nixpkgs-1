From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/man-db: build cache per package
Date: Thu, 05 Jun 2025 15:38:05 +0000
Message-ID: <414076.rc2129146683@nixpkgs.nixlore.dev>
In-Reply-To: <414076.patch.5a60010f3893@nixpkgs.nixlore.dev>
References: <414076@nixpkgs.nixlore.dev> <414076.patch.5a60010f3893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414076#discussion_r2129146683
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/man-db.nix b/nixos/modules/misc/man-db.nix
> @@ -7,6 +7,67 @@
> [...]
> +    builtins.map (lib.getOutput "devman") paths
> +  );
> +
> +  mergedMandb =
> +    pkgs.runCommand "merged-system-man-db"
> +      {
> +        # TODO: use cfg.manualPages
> +        packages = builtins.map generateMandb (lib.unique (paths ++ pathsMan ++ pathsDevman));

Nit (untested):

```suggestion
        packages = lib.pipe (paths ++ pathsMan ++ pathsDevman) [
          lib.unique
          generateMandb
        ];
```
