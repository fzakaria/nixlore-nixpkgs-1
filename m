From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] LPCNet: init at 0.5
Date: Wed, 05 Jun 2024 18:18:10 +0000
Message-ID: <316920.rc1628219987@nixpkgs.nixlore.dev>
In-Reply-To: <316920.rc1626680419@nixpkgs.nixlore.dev>
References: <316920@nixpkgs.nixlore.dev> <316920.rc1626680419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316920#discussion_r1628219987
X-GitHub-Login: markuskowa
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

curl should probably never be used directly in a package. The one hash solution means that the dataset also gets stored again when the package is updated. This would also make it easier to override the data set if necessary. 
I would recommend using `fetchurl`.
