From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] material-black-colors: init at 0-unstable-2020-12-17
Date: Fri, 09 Feb 2024 18:27:46 +0000
Message-ID: <284580.rc1484669105@nixpkgs.nixlore.dev>
In-Reply-To: <284580.patch.c2e3bdf541bc@nixpkgs.nixlore.dev>
References: <284580@nixpkgs.nixlore.dev> <284580.patch.c2e3bdf541bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284580#discussion_r1484669105
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/material-black-colors/package.nix b/pkgs/by-name/ma/material-black-colors/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/share/icons
> +    ${if colorVariants != [] then ''
> +      name= cp -r \
> +        ${lib.optionalString (colorVariants != []) toString colorVariants} \
> +        $out/share/icons/

There's something weird going on here. You're checking whether `colorVariants != []`, when this only occurs if the if-statements has already verified it. Maybe this would be better?

What's the deal with the `name` envvar btw, it doesn't seem like it's doing anything?

```suggestion
      cp -r ${lib.concatStringsSep " " colorVariants} $out/share/icons/
```
