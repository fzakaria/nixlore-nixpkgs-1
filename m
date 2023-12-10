From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitkraken: devendor bundled git
Date: Sun, 10 Dec 2023 13:04:47 +0000
Message-ID: <273098.rc1421747089@nixpkgs.nixlore.dev>
In-Reply-To: <273098.rc1421597992@nixpkgs.nixlore.dev>
References: <273098@nixpkgs.nixlore.dev> <273098.rc1421597992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273098#discussion_r1421747089
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitkraken/default.nix b/pkgs/applications/version-management/gitkraken/default.nix
> @@ -103,9 +106,11 @@ let
>        comment = "Graphical Git client from Axosoft";
>      }) ];
>  
> -    nativeBuildInputs = [ copyDesktopItems makeWrapper wrapGAppsHook ];
> +    nativeBuildInputs = [ copyDesktopItems makeWrapper wrapGAppsHook cacert ];
>      buildInputs = [ gtk3 gnome.adwaita-icon-theme ];
>  
> +    env.GIT_SSL_CAINFO = "${cacert}/etc/ssl/certs/ca-bundle.crt";

I tried several things:
- `cacert` as `nativeBuildInputs`
- `cacert` as `buindInputs`
- `cacert` neither in `nativeBuildInputs` nor `buildInputs`
- setting `GIT_SSL_CA_INFO = "${cacert}/..."`
- setting `env.GIT_SSL_CA_INFO = "${cacert}/..."`
- using `makeWrapperArgs+=("--prefix" "GIT_SSL_CAINFO" ":" "${cacert}/...")` in `postInstall`

None of them worked. In the end, the only way I managed to make it work was a variant of what I did previously:
```
pushd $out/share/${pname}/resources/app.asar.unpacked/git
for dir in bin libexec share; do
  rm -rf $dir
  ln -s ${git}/$dir $dir
done
rm -rf ssl/cacert.pem
ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt ssl/cacert.pem
popd
```

I know it’s overkill, but I can’t find another way to make it work… If you have any suggestions, I’m all ears.
