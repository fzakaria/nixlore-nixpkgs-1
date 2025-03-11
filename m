From: "sandptel" <sandptel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ilia: init at 3.1
Date: Tue, 11 Mar 2025 13:57:57 +0000
Message-ID: <380024.rc1989340305@nixpkgs.nixlore.dev>
In-Reply-To: <380024.rc1988518191@nixpkgs.nixlore.dev>
References: <380024@nixpkgs.nixlore.dev> <380024.rc1988518191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380024#discussion_r1989340305
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/il/ilia/package.nix b/pkgs/by-name/il/ilia/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    libgee
> +    ninja
> +    gtk-layer-shell
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin $out/share $out/share/glib-2.0/schemas
> +    cp src/ilia $out/share

I have tried that before, and didn't work for me. Also when I wrap the binary using makeWrapper and use this `makeWrapper $out/bin/ilia $out/bin/ilia --set GSETTINGS_SCHEMA_DIR $out/share/gsettings-schemas/ilia-3.1/glib-2.0/schemas` instead of `makeWrapper $out/share/ilia $out/bin/ilia --set GSETTINGS_SCHEMA_DIR $out/share/gsettings-schemas/ilia-3.1/glib-2.0/schemas`. The binary simply does not work. It would be helpful if you can suggest something about that as well.

I would also change the installPhase to this as not creating $out/share along with $out/share/glib-2.0/schemas does not create a difference.

```
installPhase = ''
    mkdir -p $out/bin $out/share/glib-2.0/schemas
    cp src/ilia $out/share
    runHook postInstall
  ''; 
```
