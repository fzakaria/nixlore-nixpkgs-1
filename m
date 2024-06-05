From: "matthiasdotsh" <matthiasdotsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.soundcard init at 0.4.3
Date: Wed, 05 Jun 2024 06:45:07 +0000
Message-ID: <313995.rc1627075065@nixpkgs.nixlore.dev>
In-Reply-To: <313995.rc1626664288@nixpkgs.nixlore.dev>
References: <313995@nixpkgs.nixlore.dev> <313995.rc1626664288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313995#discussion_r1627075065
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

Thank you very much for your advice here.
I don't have a MacOS to test right now, so I'm super grateful for feedback.

The [Upstream project](https://github.com/bastibe/SoundCard) says.

> SoundCard is a library for playing and recording audio without resorting to a CPython extension. Instead, it is implemented using the wonderful [CFFI](http://cffi.readthedocs.io/en/latest/) and the native audio libraries of Linux, Windows and macOS.

> SoundCard is cross-platform, and supports Linux/pulseaudio, Mac/coreaudio, and Windows/WASAPI. 


I'm not sure whether `pulseaudio` or `coraudio` should be used on a macOS with nix as package manager.
