From: "athre0z" <athre0z@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: configurable compression schema
Date: Sat, 17 Feb 2024 18:06:52 +0000
Message-ID: <289584.rc1493379644@nixpkgs.nixlore.dev>
In-Reply-To: <289584.patch.4b603ad9cd26@nixpkgs.nixlore.dev>
References: <289584@nixpkgs.nixlore.dev> <289584.patch.4b603ad9cd26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289584#discussion_r1493379644
X-GitHub-Login: athre0z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -76,6 +78,30 @@ let
> [...]
> +      compress = "cat";
> +      decompress = "cat";
> +    };
> +    gz = {
> +      ext = ".gz";
> +      nativeInputs = [ pigz ];
> +      compress = "pigz -p$NIX_BUILD_CORES -nTR";
> +      decompress = "pigz -d -p$NIX_BUILD_CORES";

Drive-by fix-up: I also restricted pigz to `NIX_BUILD_CORES` instead of letting it guess while I moved the command up here. Happy to put this into a separate commit if so desired.
