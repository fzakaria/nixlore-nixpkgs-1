From: "matthiasdotsh" <matthiasdotsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.soundcard init at 0.4.3
Date: Wed, 05 Jun 2024 09:13:14 +0000
Message-ID: <313995.rc1627329955@nixpkgs.nixlore.dev>
In-Reply-To: <313995.rc1626664288@nixpkgs.nixlore.dev>
References: <313995@nixpkgs.nixlore.dev> <313995.rc1626664288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313995#discussion_r1627329955
X-GitHub-Login: matthiasdotsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/soundcard/default.nix b/pkgs/development/python-modules/soundcard/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    rev = version;
> +    hash = "sha256-d91fhgkjnRFamMIn7hmXuHZt6kGBysAhQq8IsZ/WqHs=";
> +  };
> +
> +  patchPhase = ''
> +    substituteInPlace soundcard/pulseaudio.py \
> +      --replace "'pulse'" "'${libpulseaudio}/lib/libpulse.so'"
> +  '';

I just pushed a variant with `replace-fail`, where the patch is only applied (in `postPatch`) when we are on a linux system.
In this case I assume it's fine to use `.so` as extension.
