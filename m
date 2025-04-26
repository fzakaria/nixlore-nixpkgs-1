From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixieditor: init at 2.0.0.98-dev
Date: Sat, 26 Apr 2025 23:17:15 +0000
Message-ID: <396644.rc2061801951@nixpkgs.nixlore.dev>
In-Reply-To: <396644.patch.efdf5467e293@nixpkgs.nixlore.dev>
References: <396644@nixpkgs.nixlore.dev> <396644.patch.efdf5467e293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396644#discussion_r2061801951
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixieditor/package.nix b/pkgs/by-name/pi/pixieditor/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +    fontconfig.lib
> +    lttng-ust_2_12
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p "$out/lib"
> +    mv ./usr/{lib,share} "$out"
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    mkdir -p "$out/lib"
    mv ./usr/{lib,share} "$out"
    runHook postInstall
  '';
```
