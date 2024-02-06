From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tectonic: wrap with a correct --web-bundle
Date: Tue, 06 Feb 2024 08:22:50 +0000
Message-ID: <286615.rc1479379630@nixpkgs.nixlore.dev>
In-Reply-To: <286615.patch.771e06e9eedb@nixpkgs.nixlore.dev>
References: <286615@nixpkgs.nixlore.dev> <286615.patch.771e06e9eedb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286615#discussion_r1479379630
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tectonic/wrapper.nix b/pkgs/tools/typesetting/tectonic/wrapper.nix
> @@ -47,7 +49,8 @@ symlinkJoin {
>      # won't require a higher version of biber.
>    + ''
>      makeWrapper ${lib.getBin tectonic-unwrapped}/bin/tectonic $out/bin/tectonic \
> -      --prefix PATH : "${lib.getBin biber-for-tectonic}/bin"
> +      --prefix PATH : "${lib.getBin biber-for-tectonic}/bin" \
> +      --add-flags "--web-bundle ${tectonic.passthru.bundle.url}"

`passthru.bundleUrl`
