From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pmix: split outputs to out and dev
Date: Mon, 22 Jan 2024 11:51:22 +0000
Message-ID: <282034.rc1461750850@nixpkgs.nixlore.dev>
In-Reply-To: <282034.rc1461724345@nixpkgs.nixlore.dev>
References: <282034@nixpkgs.nixlore.dev> <282034.rc1461724345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282034#discussion_r1461750850
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pmix/default.nix b/pkgs/development/libraries/pmix/default.nix
> @@ -46,6 +52,24 @@ stdenv.mkDerivation rec {
> [...]
> +    wrapProgram $dev/bin/pmixcc \
> +      --set PMIX_INCLUDEDIR $dev/include \
> +      --set PMIX_PKGDATADIR $dev/share/pmix
> +  '';
> +
> +  postFixup = ''
> +    remove-references-to -t $dev $(readlink -f $out/lib/libpmix.so)
> +

1. As far as I can tell the include path is only used to store the build info (used for display purposes). I could not find any indication that the wiped out include/dev path is used for anything else (I will add a comment). Note that this pattern is used in all packages that use an openmpi-like build infrastructure.
2. In case upstream changes something and we accidentally wipe out more than intended, it should manifest itself in build failures of packages that depended on pmix and thus is easy to detected. I.e. you will get a error that states something like this `can not find /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-pmix-5.0.1-dev/include`.
