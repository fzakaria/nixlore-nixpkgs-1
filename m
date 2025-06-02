From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: Add support for library forwarding
Date: Mon, 02 Jun 2025 15:24:59 +0000
Message-ID: <413255.rc2121497290@nixpkgs.nixlore.dev>
In-Reply-To: <413255.patch.c81e4553eb28@nixpkgs.nixlore.dev>
References: <413255@nixpkgs.nixlore.dev> <413255.patch.c81e4553eb28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413255#discussion_r2121497290
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
> @@ -11,19 +11,98 @@
> [...]
> +      xorg.libXrender.dev
> +      xorg.xorgproto
> +    ];
> +    ignoreCollisions = true;
> +    pathsToLink = [
> +      "/include"
> +      "/lib"
> +    ];

Instead of using `runCommand`, you can use the `postBuild` field of `buildEnv` and put this in it:

```
mkdir -p $out/usr
ln -s $out/include $out/usr/
```

Then `runCommand` won't be needed as a dependency
