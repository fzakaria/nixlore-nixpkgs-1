From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] icu: use upstream icu (again) on Darwin
Date: Wed, 19 Feb 2025 23:40:14 +0000
Message-ID: <383155.rc1962534725@nixpkgs.nixlore.dev>
In-Reply-To: <383155.rc1962271719@nixpkgs.nixlore.dev>
References: <383155@nixpkgs.nixlore.dev> <383155.rc1962271719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383155#discussion_r1962534725
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bun/package.nix b/pkgs/by-name/bu/bun/package.nix
> @@ -44,7 +57,7 @@ stdenvNoCC.mkDerivation rec {
>    postPatchelf =
>      lib.optionalString stdenvNoCC.hostPlatform.isDarwin ''
>        wrapProgram $out/bin/bun \
> -        --prefix DYLD_LIBRARY_PATH : ${lib.makeLibraryPath [ darwin.ICU ]}
> +        --prefix DYLD_LIBRARY_PATH : ${lib.makeLibraryPath [ icucore ]}
>      ''

I never tried `install_name_tool`. I can switch it to `install_name_tool`, but that will also require re-signing the binary with an ad hoc signature (using either sigtool or rcodesign). This seemed like the easier change.

My primary concern is not causing a regression for users who needed https://github.com/NixOS/nixpkgs/pull/358195. We can revisit dropping old version workarounds once the minimum version is bumped for 25.11.
