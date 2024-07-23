From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] clevis: 19 -> 20
Date: Tue, 23 Jul 2024 07:11:24 +0000
Message-ID: <294314.rc1687543539@nixpkgs.nixlore.dev>
In-Reply-To: <294314.patch.45131772f94c@nixpkgs.nixlore.dev>
References: <294314@nixpkgs.nixlore.dev> <294314.patch.45131772f94c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294314#discussion_r1687543539
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clevis/package.nix b/pkgs/by-name/cl/clevis/package.nix
> @@ -72,6 +60,30 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>  
> +  postPatch = ''
> +    for f in $(find src/ -type f); do
> +      grep -q "/bin/cat" "$f" && substituteInPlace "$f" \
> +        --replace-fail '/bin/cat' '${lib.getExe' coreutils "cat"}' || true
> +    done
> +  '';

Personally, I think that putting a `postPatch` attribute right after the `patches` attribute is more intuitive, and it also reduces the diff and makes reading the commits of the PR one by one a better experience.
