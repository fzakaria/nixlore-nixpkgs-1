From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuchsia-cursor: init at 2.0.0
Date: Sun, 28 Jan 2024 15:59:25 +0000
Message-ID: <284547.rc1468892384@nixpkgs.nixlore.dev>
In-Reply-To: <284547.patch.bed3a0ff1cec@nixpkgs.nixlore.dev>
References: <284547@nixpkgs.nixlore.dev> <284547.patch.bed3a0ff1cec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284547#discussion_r1468892384
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/fuchsia-cursor/package.nix b/pkgs/by-name/fu/fuchsia-cursor/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +      ${lib.optionalString (themeVariants != []) "-d bitmaps/" + builtins.toString themeVariants + " -n " + builtins.toString themeVariants} \
> +      ${lib.optionalString (sizeVariants != []) "-s " + builtins.toString sizeVariants} \
> +      ${lib.optionalString (platformVariants != []) "-p " + builtins.toString platformVariants} \
> +      -o $out/share/icons
> +    '' else ''
> +    name= ctgen build.toml -d bitmaps/Fuchsia -n Fuchsia \
> +      ${lib.optionalString (sizeVariants != []) "-s " + builtins.toString sizeVariants} \
> +      ${lib.optionalString (platformVariants != []) "-p " + builtins.toString platformVariants} \

```suggestion
      ${lib.optionalString (themeVariants != []) "-d bitmaps/" + toString themeVariants + " -n " + toString themeVariants} \
      ${lib.optionalString (sizeVariants != []) "-s " + toString sizeVariants} \
      ${lib.optionalString (platformVariants != []) "-p " + toString platformVariants} \
      -o $out/share/icons
    '' else ''
    name= ctgen build.toml -d bitmaps/Fuchsia -n Fuchsia \
      ${lib.optionalString (sizeVariants != []) "-s " + toString sizeVariants} \
      ${lib.optionalString (platformVariants != []) "-p " + toString platformVariants} \
```
builtins. can be ommited here
