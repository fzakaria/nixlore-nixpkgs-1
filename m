From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nero-umu: init at 1.1.1
Date: Wed, 18 Jun 2025 12:34:50 +0000
Message-ID: <417756.rc2154487180@nixpkgs.nixlore.dev>
In-Reply-To: <417756.patch.07bf7cc418af@nixpkgs.nixlore.dev>
References: <417756@nixpkgs.nixlore.dev> <417756.patch.07bf7cc418af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417756#discussion_r2154487180
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nero-umu/package.nix b/pkgs/by-name/ne/nero-umu/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +    icoutils
> +    umu-launcher
> +    winetricks
> +    mangohud
> +    gamescope
> +    gamemode
> +  ];
> +

```suggestion
  runtimeDeps = [

  ];
```

Put all stuff previously in `lib.makeBinPath` here and rewrite `lib.makeBinPath [ ... ]` to `lib.makeBinPath finalAttrs.runtimeDeps`. This is to make it overridable.
