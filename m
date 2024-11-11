From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsc-safenet: 10.8.28 -> 10.8.1050
Date: Mon, 11 Nov 2024 12:06:06 +0000
Message-ID: <355186.rc1836570092@nixpkgs.nixlore.dev>
In-Reply-To: <355186.patch.0f63e08fee53@nixpkgs.nixlore.dev>
References: <355186@nixpkgs.nixlore.dev> <355186.patch.0f63e08fee53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355186#discussion_r1836570092
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pc/pcsc-safenet/package.nix b/pkgs/by-name/pc/pcsc-safenet/package.nix
> @@ -4,24 +4,22 @@
> [...]
> -      versionWithUnderscores = builtins.replaceStrings ["."] ["_"] version;
> -    in fetchzip {
> -      url = "https://www.digicert.com/StaticFiles/SAC_${versionWithUnderscores}_GA_Build.zip";
> -      hash = "sha256-7XWj3T9/KnmgQ05urOJV6dqgkAS/A2G7efnqjQO2ing=";
> -    };
> +  src = fetchzip {
> +    # URL version name is different that the version name of the .deb file inside
> +    url = "https://www.digicert.com/StaticFiles/Linux_SAC_10_8_R1_GA.zip";

Are you sure "R1_GA" will always be patch version 1050?
