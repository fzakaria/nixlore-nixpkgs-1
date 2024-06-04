From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.soundcard init at 0.4.3
Date: Tue, 04 Jun 2024 22:21:35 +0000
Message-ID: <313995.rc1626664288@nixpkgs.nixlore.dev>
In-Reply-To: <313995.patch.b74c97b315b1@nixpkgs.nixlore.dev>
References: <313995@nixpkgs.nixlore.dev> <313995.patch.b74c97b315b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313995#discussion_r1626664288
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

The newer `--replace-fail` flags should be used instead of the legacy `--replace` flag, since it won't silently fail.

Also, I think it's safer to also include `dlopen` in the replacement to not accidentally replace other instances of the `'pulse'` literal.

And finally, `libpulse.so` is only valid on linux systems. On darwin/Mac it's not `.so` but `.dylib`. `stdenv.hostPlatform.extensions.sharedLibrary` can be used instead, which evaluates to `.so` or `.dylib` depending on which system you're building for.


```suggestion
  patchPhase =
    let
      libpulse = "${libpulseaudio}/lib/libpulse${stdenv.hostPlatform.extensions.sharedLibrary}";
    in
    ''
      substituteInPlace soundcard/pulseaudio.py \
          --replace-fail "dlopen('pulse')" "dlopen('${libpulse}')"
    '';
```
