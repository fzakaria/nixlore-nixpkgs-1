From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-greeter: init at unstable-2023-11-08
Date: Thu, 09 Nov 2023 00:24:17 +0000
Message-ID: <266138.rc1387339735@nixpkgs.nixlore.dev>
In-Reply-To: <266138.patch.44267aa084b8@nixpkgs.nixlore.dev>
References: <266138@nixpkgs.nixlore.dev> <266138.patch.44267aa084b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266138#discussion_r1387339735
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-greeter/package.nix b/pkgs/by-name/co/cosmic-greeter/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    };
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace justfile --replace '#!/usr/bin/env' "#!$(command -v env)"
> +  '';
> +
> +  nativeBuildInputs = [ rustPlatform.bindgenHook cmake just pkg-config which lld util-linuxMinimal ];

```suggestion
  nativeBuildInputs = [ rustPlatform.bindgenHook cmake just pkg-config ];
```

I can't tell that `util-linux`, `lld`, or `which` are used in the upstream build (and the debian `control` file doesn't list them as build dependencies), so they should probably be removed here
