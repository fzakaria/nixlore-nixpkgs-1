From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.soundcard init at 0.4.3
Date: Wed, 05 Jun 2024 07:57:33 +0000
Message-ID: <313995.rc1627196486@nixpkgs.nixlore.dev>
In-Reply-To: <313995.rc1626664288@nixpkgs.nixlore.dev>
References: <313995@nixpkgs.nixlore.dev> <313995.rc1626664288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313995#discussion_r1627196486
X-GitHub-Login: TomaSajt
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

Okay, I asked around on the Matrix chat about `dlopen` on darwin, still waiting for a response.

The current patching should be changed, then, to only happen on linux.
This can be done with
```nix
postPatch = lib.optionalString stdenv.isLinux ''
  substituteInPlace ....
'';
```
