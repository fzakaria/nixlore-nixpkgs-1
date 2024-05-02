From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud-client-bin: init at 3.13.0
Date: Thu, 02 May 2024 16:02:09 +0000
Message-ID: <308426.rc1587886627@nixpkgs.nixlore.dev>
In-Reply-To: <308426@nixpkgs.nixlore.dev>
References: <308426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308426#discussion_r1587886627
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/nextcloud-client-bin/generic.nix b/pkgs/applications/networking/nextcloud-client-bin/generic.nix
> @@ -0,0 +1,50 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://nextcloud.com";
> +    license = licenses.gpl2Plus;
> +    maintainers = [  ];
> +    platforms = platforms.darwin;
> +    mainProgrm = "nextcloud";
> +  };
> +}

```suggestion
in stdenv.mkDerivation (finalAttrs: {
  inherit pname version;

  src = fetchurl {
    inherit url hash;
  };

  unpackPhase = lib.optionalString stdenv.isDarwin
  ''
    7z x $src
    bsdtar -xf Payload~
  '';

  nativeBuildInputs = lib.optionalString stdenv.isDarwin [
    p7zip
    libarchive
  ];

  installPhase = lib.optionalString stdenv.isDarwin
  ''
    runHook preInstall

    mkdir -p $out/Applications
    ls
    cp -R Applications/Nextcloud.app $out/Applications

    runHook postInstall
  '';

  meta = with lib; {
    homepage = "https://nextcloud.com";
    license = licenses.gpl2Plus;
    maintainers = [  ];
    platforms = platforms.darwin;
    mainProgrm = "nextcloud";
  };
})
```

https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293
