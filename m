From: "dxwil" <dxwil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] widevine-cdm: add aarch64 support
Date: Tue, 27 Aug 2024 08:35:47 +0000
Message-ID: <337261.rc1732393714@nixpkgs.nixlore.dev>
In-Reply-To: <337261.rc1732017756@nixpkgs.nixlore.dev>
References: <337261@nixpkgs.nixlore.dev> <337261.rc1732017756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337261#discussion_r1732393714
X-GitHub-Login: dxwil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/misc/widevine-cdm.nix b/pkgs/applications/networking/browsers/misc/widevine-cdm.nix
> @@ -1,34 +1,74 @@
> [...]
> +
> +    installPhase = ''
> +      mkdir -p "$out/bin/"
> +      cp widevine_fixup.py "$out/bin/"
> +    '';
> +  } else null;
> +
> +  src = if stdenv.isAarch64 then fetchurl {

from my testing fetchurl doesn't know how to unpack a zip file without specifying an unpackPhase
