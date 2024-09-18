From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 010editor: init at 15.0.1
Date: Wed, 18 Sep 2024 08:24:07 +0000
Message-ID: <331313.rc1764616667@nixpkgs.nixlore.dev>
In-Reply-To: <331313.patch.f4be7b83f154@nixpkgs.nixlore.dev>
References: <331313@nixpkgs.nixlore.dev> <331313.patch.f4be7b83f154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331313#discussion_r1764616667
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_0/_010editor/package.nix b/pkgs/by-name/_0/_010editor/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +    ''
> +    + lib.optionalString stdenv.isDarwin ''
> +      mkdir -p $out/Applications
> +      cp -r *.app $out/Applications
> +    ''
> +    + ''
> +      runHook postInstall
> +    '';

the phase's structure would be more obvious with the platform-specific code lifted out:
```suggestion
  installPhase = let
    darwinInstall = "install -Dt $out/Applications *.app";
    linuxInstall = ''
      install -Dt $out/opt source/*

      # Patch executable runtime
      patchelf \
        --set-rpath ${stdenv.cc.cc.lib}/lib:${stdenv.cc.cc.lib}/lib64 \
        $out/opt/${finalAttrs.pname}

      # Unset wrapped QT plugins since they're already included in the package,
      # else the program crashes because of the conflict
      makeWrapper $out/opt/${finalAttrs.pname} $out/bin/${finalAttrs.pname} \
        --unset QT_PLUGIN_PATH

      # Copy the icon and generated desktop file
      install -D $out/opt/010_icon_128x128.png -t $out/share/icons/hicolor/128x128/apps/
      install -D $desktopItem/share/applications/* -t $out/share/applications/
    ''; in ''
      runHook preInstall
      ${if stdenv.isDarwin then darwinInstall else if stdenv.isLinux then linuxInstall else "exit 1"}
      runHook postInstall
    '';
```

I also replaced some `mkdir && cp` with `install` to simplify
