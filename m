From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] material-black-colors: init at 0-unstable-2020-12-17
Date: Mon, 29 Jan 2024 06:47:17 +0000
Message-ID: <284580.rc1469139307@nixpkgs.nixlore.dev>
In-Reply-To: <284580.patch.c2e3bdf541bc@nixpkgs.nixlore.dev>
References: <284580@nixpkgs.nixlore.dev> <284580.patch.c2e3bdf541bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284580#discussion_r1469139307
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
> +    name= cp -r \
> +      ${lib.optionalString (colorVariants != []) toString colorVariants} \
> +      $out/share/icons/

nit: I think indenting this command would make it a bit easier to see where the `if` statement starts and ends. Personal opinion, feel free to ignore.

```suggestion
      name= cp -r \
        ${lib.optionalString (colorVariants != []) toString colorVariants} \
        $out/share/icons/
```
