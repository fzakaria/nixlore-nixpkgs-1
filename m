From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chadwm: init at 0-unstable-2024-02-14
Date: Tue, 27 Feb 2024 09:14:01 +0000
Message-ID: <290526.rc1503890419@nixpkgs.nixlore.dev>
In-Reply-To: <290526.patch.435972caf8b4@nixpkgs.nixlore.dev>
References: <290526@nixpkgs.nixlore.dev> <290526.patch.435972caf8b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290526#discussion_r1503890419
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chadwm/package.nix b/pkgs/by-name/ch/chadwm/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    feh
> +    acpi
> +    rofi
> +    xorg.libX11
> +    xorg.libXft
> +    xorg.libXinerama
> +    xorg.xsetroot
> +  ];

```suggestion

  buildInputs = [
    imlib2
    libX11
    libXft
    libXinerama
  ];
  
```

xorg dependencies are passed in via `callPackage`, you can use them directly without the `xorg.` prefix (after updating the arg list at the top of the file).

Also, I don't believe some of these are necessary, looking at the repo.
* https://github.com/siduck/chadwm/blob/main/chadwm/dwm.c#L23-L47
* https://github.com/siduck/chadwm/blob/main/chadwm/drw.c#L2-L7
