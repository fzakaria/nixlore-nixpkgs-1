From: "kkoniuszy" <kkoniuszy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwig-studio5: 5.18 -> 5.19
Date: Sun, 23 Jun 2024 18:09:16 +0000
Message-ID: <321780.rc1650155979@nixpkgs.nixlore.dev>
In-Reply-To: <321780.patch.4154834be5af@nixpkgs.nixlore.dev>
References: <321780@nixpkgs.nixlore.dev> <321780.patch.4154834be5af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321780#discussion_r1650155979
X-GitHub-Login: kkoniuszy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix
> @@ -27,11 +27,12 @@
> [...]
> -  version = "5.1.8";
> +  version = "5.1.9";
>  
>    src = fetchurl {
> -    url = "https://downloads.bitwig.com/stable/${version}/${pname}-${version}.deb";
> -    sha256 = "sha256-KxNLae/uTYL1m/X+/7wr7hhKfw31NpB9Mw9RzfrTuus=";
> +    url = "https://www.bitwig.com/dl/Bitwig%20Studio/${version}/installer_linux/";
> +    curlOpts = "--location";

You don't need to add `--location` to `curlOpts`. `fetchurl` uses it by default anyway: https://github.com/NixOS/nixpkgs/blob/e0ba5d6aaf27ed0deb1ad168bd151a6fd23634f1/pkgs/build-support/fetchurl/builder.sh#L12-L14
