From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] waydroid-helper: fix dependencies and `WrapperArgs` issues
Date: Sat, 21 Jun 2025 08:33:24 +0000
Message-ID: <412027.rc2159978400@nixpkgs.nixlore.dev>
In-Reply-To: <412027.patch.9e862097f663@nixpkgs.nixlore.dev>
References: <412027@nixpkgs.nixlore.dev> <412027.patch.9e862097f663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412027#discussion_r2159978400
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waydroid-helper/package.nix b/pkgs/by-name/wa/waydroid-helper/package.nix
> @@ -54,13 +55,15 @@ python3Packages.buildPythonApplication rec {
>      pkg-config
>      wrapGAppsHook4
>      desktop-file-utils
> +    bash

```suggestion
```

Also remove that

```
    substituteInPlace waydroid_helper/waydroid-cli.in \
      --replace-fail "/bin/bash" "${bash}/bin/bash"
```

And see if `waydroid-cli` in the output has the correct shebang.

Please also read https://nixos.org/manual/nixpkgs/unstable/#variables-specifying-dependencies and https://nixos.org/manual/nixpkgs/unstable/#variables-specifying-dependencies
