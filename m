From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weasis: hardcode jre to jdk23 to fully encapsulate package
Date: Thu, 01 May 2025 15:50:31 +0000
Message-ID: <398479.rc2070436161@nixpkgs.nixlore.dev>
In-Reply-To: <398479.rc2068049445@nixpkgs.nixlore.dev>
References: <398479@nixpkgs.nixlore.dev> <398479.rc2068049445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398479#discussion_r2070436161
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/weasis/package.nix b/pkgs/by-name/we/weasis/package.nix
> @@ -2,7 +2,7 @@
>    lib,
>    stdenv,
>    fetchzip,
> -  jre,
> +  jdk23,

I think this is valid.

The `jre` argument is usually provided, so that people may use a minimal jdk, that only has to minimum required modules.

However, from what I've seen, the `build/script/package-weasis.sh` script itself does the stripping of the provided jdk via `jpackage` (which uses `jlink` internally, which is what nixpkgs uses for minimal JREs).

While this change may change the exact `.override` interface of the package, IMO it's no big deal.
