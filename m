From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] macmon: init at v0.3.3
Date: Tue, 12 Nov 2024 00:16:10 +0000
Message-ID: <354348.rc1837328249@nixpkgs.nixlore.dev>
In-Reply-To: <354348.r2428354467@nixpkgs.nixlore.dev>
References: <354348@nixpkgs.nixlore.dev> <354348.r2428354467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354348#discussion_r1837328249
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/macmon/default.nix b/pkgs/os-specific/darwin/macmon/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    repo = "macmon";
> +    rev = "v${version}";
> +    hash = "sha256-COpEjK1LUwGzhSgD09D4gx+MtS2hT0qt06rTPT8JQiQ=";
> +  };
> +
> +  cargoHash = "sha256-DTkpFGl8kTWttFGKTCpny2L0IRrCgpnnXaKIFoxWrW4=";
> +
> +  buildInputs = [ darwin.apple_sdk.frameworks.IOKit ];

```suggestion
```

Not needed anymore, as `apple-sdk` is implicitly added to the `stdenv` when on Darwin (all frameworks are directly available).

https://discourse.nixos.org/t/the-darwin-sdks-have-been-updated/55295
