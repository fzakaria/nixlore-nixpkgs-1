From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Imhex darwin
Date: Sat, 27 Jul 2024 07:23:19 +0000
Message-ID: <330303.rc1693912883@nixpkgs.nixlore.dev>
In-Reply-To: <330303.patch.19c568f3871f@nixpkgs.nixlore.dev>
References: <330303@nixpkgs.nixlore.dev> <330303.patch.19c568f3871f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330303#discussion_r1693912883
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imhex/package.nix b/pkgs/by-name/im/imhex/package.nix
> @@ -60,29 +62,33 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>  
> -  # rsync is used here so we can not copy the _schema.json files
>    postInstall = ''
>      mkdir -p $out/share/imhex
> -    rsync -av --exclude="*_schema.json" ${patterns_src}/{constants,encodings,includes,magic,patterns} $out/share/imhex
> +    cp -aR ${patterns_src}/{constants,encodings,includes,magic,patterns} $out/share/imhex
> +    find $out/share/imhex -name '*_schema.json' -exec rm {} \;

* After building this locally `share/imhex/constants/_schema.json` still exists, I'm uncertain why the find command does not properly remove it 🤔 

* A ~~solution~~workaround for the current darwin build issue is to manually fix the reference to `libimhex` in the app using `install_name_tool`. I'm not particularly fond of doing it this way and maybe someone from @NixOS/darwin-maintainers has a better approach or idea.
```suggestion
    find $out/share/imhex -name '*_schema.json' -exec rm {} \;
  '' + lib.optionalString stdenv.isDarwin ''
    mkdir -p $out/Applications
    mv $out/imhex.app $out/Applications
    install_name_tool \
      -change "$out/lib/libimhex.${finalAttrs.version}${stdenv.hostPlatform.extensions.sharedLibrary}" \
      "@executable_path/../Frameworks/libimhex.${finalAttrs.version}${stdenv.hostPlatform.extensions.
⣀ sharedLibrary}" \
      "$out/Applications/imhex.app/Contents/MacOS/imhex"
```
