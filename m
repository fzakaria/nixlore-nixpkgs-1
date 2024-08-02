From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: add darwin support
Date: Fri, 02 Aug 2024 19:16:40 +0000
Message-ID: <331824.rc1702234310@nixpkgs.nixlore.dev>
In-Reply-To: <331824.patch.437d3e574d63@nixpkgs.nixlore.dev>
References: <331824@nixpkgs.nixlore.dev> <331824.patch.437d3e574d63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331824#discussion_r1702234310
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/logseq/package.nix b/pkgs/by-name/lo/logseq/package.nix
> @@ -13,32 +14,43 @@
> [...]
> -  inherit (finalAttrs) pname version src appimageContents;
> -
> +  inherit (finalAttrs) pname version src;
> +  inherit (stdenv.hostPlatform) system;
> +  selectSystem = attrs: attrs.${system} or (throw "Unsupported system: ${system}");
> +  suffix = selectSystem {
> +    x86_64-linux = "linux-x64-${version}.AppImage";
> +    x86_64-darwin = "drawin-x64-${version}.zip";

```suggestion
    x86_64-darwin = "darwin-x64-${version}.zip";
```

Is `drawin` on purpose?
