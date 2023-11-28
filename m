From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] universal-android-debloater: init at 0.6.1
Date: Tue, 28 Nov 2023 13:50:11 +0000
Message-ID: <269661.rc1407796612@nixpkgs.nixlore.dev>
In-Reply-To: <269661.patch.6c6f790f33e9@nixpkgs.nixlore.dev>
References: <269661@nixpkgs.nixlore.dev> <269661.patch.6c6f790f33e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269661#discussion_r1407796612
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/universal-android-debloater/package.nix b/pkgs/by-name/un/universal-android-debloater/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  postInstall = ''
> +    wrapProgram $out/bin/uad_gui \
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ fontconfig freetype libglvnd xorg.libX11 xorg.libXcursor xorg.libXi xorg.libXrandr ]} \
> +      --suffix PATH : ${lib.makeBinPath [ android-tools ]}
> +  '';
> +
> +  meta = with lib; {
> +    description = "A tool to debloat non-rooted Android devices";

```suggestion
    description = "A tool to debloat non-rooted Android devices";
    changelog = "https://github.com/Universal-Debloater-Alliance/universal-android-debloater/blob/${src.rev}/CHANGELOG.md";
```
