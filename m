From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] tabby-terminal: init at 1.0.223
Date: Thu, 26 Dec 2024 17:30:38 +0000
Message-ID: <368048.rc1898033206@nixpkgs.nixlore.dev>
In-Reply-To: <368048.r2523369274@nixpkgs.nixlore.dev>
References: <368048@nixpkgs.nixlore.dev> <368048.r2523369274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368048#discussion_r1898033206
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby-terminal/package.nix b/pkgs/by-name/ta/tabby-terminal/package.nix
> @@ -0,0 +1,258 @@
> [...]
> +        http-server http-cache &
> +      ''
> +      # Rebuild all the needed packages using electron-rebuild
> +      + builtins.concatStringsSep "\n" (
> +        map (pkg: ''
> +          yarn --offline electron-rebuild -v ${electronPackage.version} -m ${pkg} -f -d "http://localhost:8080"
> +        '') rebuildPkgs
> +      )

Use `lib.concatMapStringsSep`. Alternatively I wonder if this should just be written in Bash:

```bash
for pkg in "$rebuildPkgs[@]"; do
  yarn --offline electron-rebuild -v ${electronPackage.version} -m $pkg -f -d "http://localhost:8000"
done
```

```suggestion
      + lib.concatMapStringsSep "\n" (pkg: ''
        yarn --offline electron-rebuild -v ${electronPackage.version} -m ${pkg} -f -d "http://localhost:8080"
      '') rebuildPkgs
```
