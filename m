From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] LPCNet: init at 0.5
Date: Thu, 06 Jun 2024 06:26:27 +0000
Message-ID: <316920.rc1628840683@nixpkgs.nixlore.dev>
In-Reply-To: <316920.rc1626680419@nixpkgs.nixlore.dev>
References: <316920@nixpkgs.nixlore.dev> <316920.rc1626680419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316920#discussion_r1628840683
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lp/LPCNet/package.nix b/pkgs/by-name/lp/LPCNet/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    owner = "drowe67";
> +    repo = "LPCNet";
> +    rev = "v${finalAttrs.version}";
> +    sha256 = "sha256-9VxPD5GAIymr9TOAZmL69y+bcGAkdIJ6//EIeHDX9AQ=";
> +    # Also download prebuilt neural network model that is needed during the build.
> +    postFetch = ''
> +      mkdir $out/build
> +      curl \

> curl should probably never be used directly in a package. The one hash solution means that the dataset also gets stored again when the package is updated. This would also make it easier to override the data set if necessary. I would recommend using `fetchurl`.

Indeed being able to override it is a good reason to use `fetchurl` - in cases like the `rowetel.com` server is down.. Thanks :)
