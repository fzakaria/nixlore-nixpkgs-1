From: "tmarkov" <tmarkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsc-safenet: 10.8.28 -> 10.8.1050
Date: Mon, 11 Nov 2024 12:36:57 +0000
Message-ID: <355186.rc1836608806@nixpkgs.nixlore.dev>
In-Reply-To: <355186.rc1836570092@nixpkgs.nixlore.dev>
References: <355186@nixpkgs.nixlore.dev> <355186.rc1836570092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355186#discussion_r1836608806
X-GitHub-Login: tmarkov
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

Well, so far they have been putting each new version with a new file name, so I assume they will continue.

The latest version is just distributed as 10.8 R1 for some reason (most likely because Windows versions have been 10.8 R? for a while, up to R8 now). On the other hand, the .deb file in the archive, as well as the .so files in it, say 10.8.1050.

So the version essentially has two different names: R1 and 1050. I went with 1050 for the package name.
