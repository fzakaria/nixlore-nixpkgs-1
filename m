From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] _86Box: bring roms together
Date: Thu, 21 Mar 2024 17:26:52 +0000
Message-ID: <288072.rc1534340918@nixpkgs.nixlore.dev>
In-Reply-To: <288072.patch.f27f53853313@nixpkgs.nixlore.dev>
References: <288072@nixpkgs.nixlore.dev> <288072.patch.f27f53853313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288072#discussion_r1534340918
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/86box/default.nix b/pkgs/applications/emulators/86box/default.nix
> @@ -48,36 +49,42 @@ stdenv.mkDerivation rec {
> [...]
> +  postInstall = let
> +    romsRepo = fetchFromGitHub {
> +      owner = "86Box";
> +      repo = "roms";
> +      rev = "v${version}";
> +      hash = "sha256-1HtoizO0QIGNjQTW0clzRp40h1ulw55+iTYz12UJSms=";
> +    };
> +  in (lib.optionalString stdenv.isLinux ''

This is a bit better, but still a bit unreadable IMO, what I meant before is to use:

```nix
let
  romsRepo = ...
in stdenv.mkDerivation rec {
}
```

Another option, which is even better IMO, would be, to use:

```nix
stdenv.mkDerivation(finalAttrs: {
  ...
  passthru = {
    roms = fetchFromGitHub {
       ...
    };
  };

  postInstall = ''
  '' + lib.optionalString unfreeEnableRoms ''
    ln -s ${finalAttrs.passthru.roms} $out/...
  '';
```

This way, users who want to modify the roms derivation, could do it declarativly with:

```nix
my86box = _86box-with-roms.overrideAttrs:(finalAttrs: {
  passthru.roms = fetchFromGitHub {
    # Use my fork...
  };
};
```

I'm not totally sure about the above, so it is worth testing - you can insert that expression in `all-packages.nix` and try to build it and test it this way.
