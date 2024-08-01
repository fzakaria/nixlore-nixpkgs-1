From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages.torch: use binary package for installation
Date: Thu, 01 Aug 2024 19:12:57 +0000
Message-ID: <328980.rc1700700530@nixpkgs.nixlore.dev>
In-Reply-To: <328980.rc1694404645@nixpkgs.nixlore.dev>
References: <328980@nixpkgs.nixlore.dev> <328980.rc1694404645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328980#discussion_r1700700530
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -11,6 +11,13 @@ let
> [...]
>    };
>  
> +  # Set the correct string to download either the binary for
> +  # the cpu version of the torch package, or the
> +  # the cuda-enabled version.
> +  # To use gpu acceleration, set `config.cudaSupport = true;`
> +  # when importing nixpkgs in your shell
> +  accel = if pkgs.config.cudaSupport then "cu118" else "cpu";

done!
