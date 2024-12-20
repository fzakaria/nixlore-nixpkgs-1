From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sieve: init at 0.6.1-unstable-2025-01-06
Date: Fri, 20 Dec 2024 15:15:21 +0000
Message-ID: <331070.rc1894059816@nixpkgs.nixlore.dev>
In-Reply-To: <331070.patch.f809e4cb880c@nixpkgs.nixlore.dev>
References: <331070@nixpkgs.nixlore.dev> <331070.patch.f809e4cb880c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331070#discussion_r1894059816
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sieve/package.nix b/pkgs/by-name/si/sieve/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +    ${lib.optionalString stdenv.isLinux ''
> +      mkdir -p $out/{share,bin}
> +      cp -r $build_dir $out/share/sieve
> +
> +      # copy icon
> +      icon_dir=$out/share/icons/hicolor/64x64/apps
> +      mkdir -p $icon_dir
> +      cp $build_dir/libs/icons/linux.png $icon_dir/sieve.png

The `icon_dir` variable seems redundant as it's only used once. We can also use `install` to create the destination and copy the file in one line:

```suggestion
      install -D $build_dir/libs/icons/linux.png $out/share/icons/hicolor/64x64/apps/sieve.png
```
