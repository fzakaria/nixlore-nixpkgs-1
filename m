From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] volk: 3.0.0 -> 3.1.2
Date: Wed, 31 Jul 2024 10:40:47 +0000
Message-ID: <330477.rc1698296416@nixpkgs.nixlore.dev>
In-Reply-To: <330477.rc1698226307@nixpkgs.nixlore.dev>
References: <330477@nixpkgs.nixlore.dev> <330477.rc1698226307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330477#discussion_r1698296416
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/volk2/package.nix b/pkgs/by-name/vo/volk2/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  postInstall = lib.optionalString (!stdenv.isDarwin) ''
> +    ${removeReferencesTo}/bin/remove-references-to -t ${stdenv.cc} $(readlink -f $out/lib/libvolk.so)
> +  '';
> +
> +  nativeBuildInputs = [
> +    cmake
> +    python311
> +    python311.pkgs.mako

> Would be nice to comment why we can't use 3.12

Done.
