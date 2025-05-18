From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geteduroam: init at 0.10
Date: Sun, 18 May 2025 04:16:03 +0000
Message-ID: <408187.rc2094350254@nixpkgs.nixlore.dev>
In-Reply-To: <408187.patch.65888ccba939@nixpkgs.nixlore.dev>
References: <408187@nixpkgs.nixlore.dev> <408187.patch.65888ccba939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408187#discussion_r2094350254
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geteduroam/package.nix b/pkgs/by-name/ge/geteduroam/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +      --replace-fail \
> +        "ExecStart=/usr/bin/geteduroam-notifcheck" \
> +        "ExecStart=$out/bin/geteduroam-notifcheck"
> +  '';
> +
> +  nativeBuildInputs = [
> +    makeWrapper
> +  ];

```suggestion
  postInstall = ''
    wrapProgram $out/bin/geteduroam-gui \
      --set-default PUREGOTK_LIB_FOLDER ${finalAttrs.passthru.libraryPath}/lib \
      ${gappsWrapperArgs[@]}

    # copy notifcheck service
    mkdir -p $out/lib/systemd/system/
    cp -v systemd/user/geteduroam/* $out/lib/systemd/system/
    substituteInPlace $out/lib/systemd/system/geteduroam-notifs.service \
      --replace-fail \
        "ExecStart=/usr/bin/geteduroam-notifcheck" \
        "ExecStart=$out/bin/geteduroam-notifcheck"
  '';

  nativeBuildInputs = [
    makeWrapper
    wrapGAppsHook4
  ];
  
  dontWrapGApps = true;
```
