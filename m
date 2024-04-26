From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystfel: 0.10.2 -> 0.11.0
Date: Fri, 26 Apr 2024 06:08:14 +0000
Message-ID: <305305.rc1580520769@nixpkgs.nixlore.dev>
In-Reply-To: <305305.rc1580111265@nixpkgs.nixlore.dev>
References: <305305@nixpkgs.nixlore.dev> <305305.rc1580111265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305305#discussion_r1580520769
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/crystfel/default.nix b/pkgs/applications/science/physics/crystfel/default.nix
> @@ -169,13 +170,29 @@ let
> [...]
> +    };
> +
> +    nativeBuildInputs = [ gfortran ];
> +    buildInputs = [ zlib ];
> +
> +    preBuild = ''
> +      makeFlagsArray+=("PREFIX=$out")
> +    '';

Not sure, but seems to work the same, fixed.
