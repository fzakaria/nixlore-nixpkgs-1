From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcsx2: 1.7.5587 -> 1.7.5779
Date: Mon, 13 May 2024 15:52:59 +0000
Message-ID: <305509.rc1598701136@nixpkgs.nixlore.dev>
In-Reply-To: <305509.patch.b0a14018d37f@nixpkgs.nixlore.dev>
References: <305509@nixpkgs.nixlore.dev> <305509.patch.b0a14018d37f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305509#discussion_r1598701136
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2755,7 +2755,21 @@ with pkgs;
> [...]
>  
> -  pcsx2 = qt6Packages.callPackage ../applications/emulators/pcsx2 { };
> +  pcsx2 = callPackage ../by-name/pc/pcsx2/package.nix {
> +    shaderc = shaderc.overrideAttrs (old: {
> +      patches = (old.patches or [ ]) ++ [
> +        (fetchpatch {
> +          url = "file://${pcsx2.src}/.github/workflows/scripts/common/shaderc-changes.patch";
> +          hash = "sha256-cD/gZwo7ARoePbEsHGHV34sx6MomfNOM7BSZDH1NlZM=";

Hash should be `sha256-Ps/D+CdSbjVWg3ZGOEcgbpQbCNkI5Nuizm4E5qiM9Wo=`
