From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ringracers: init at 2.3
Date: Thu, 25 Apr 2024 17:23:30 +0000
Message-ID: <306820.rc1579865970@nixpkgs.nixlore.dev>
In-Reply-To: <306820.patch.e6fe91d18677@nixpkgs.nixlore.dev>
References: <306820@nixpkgs.nixlore.dev> <306820.patch.e6fe91d18677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306820#discussion_r1579865970
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/ringracers/package.nix b/pkgs/by-name/ri/ringracers/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +      runHook preInstall
> +
> +      mkdir -p $out/share/ringracers
> +      cp -r * $out/share/ringracers
> +
> +      runHook postInstall
> +    '';
> +  };

If there's a no special reason to use the `/share/ringracers` structure, then you could just use `fetchzip` by itself.
`fetchzip` already outputs a derivation that is acceptable for usage as an `assets` derivation. Though if you do this, you'll need to remove the `/share/ringracers` part from the `makeWrapper` section.

```suggestion
  assets = fetchzip {
    name = "${finalAttrs.pname}-${finalAttrs.version}-assets";
    url = "https://github.com/KartKrewDev/RingRacers/releases/download/v${finalAttrs.version}/Dr.Robotnik.s-Ring-Racers-v${finalAttrs.version}-Assets.zip";
    hash = "sha256-qTWDp5jfpBtEcYmzsxeE6XaohjCjSl/x8eXxnIdhCxY=";
    stripRoot = false;
  };
```
