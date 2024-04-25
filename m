From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Patch RPATH for pre-built node modules in vesktop, terra-station, standardnotes, and logseq
Date: Thu, 25 Apr 2024 00:41:14 +0000
Message-ID: <306421.rc1578670186@nixpkgs.nixlore.dev>
In-Reply-To: <306421.patch.84d675aaa9f9@nixpkgs.nixlore.dev>
References: <306421@nixpkgs.nixlore.dev> <306421.patch.84d675aaa9f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306421#discussion_r1578670186
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
> @@ -133,6 +136,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      ];
> +    in
> +    ''
> +      find $out/ -name '*.node' -exec patchelf \
> +        --add-rpath "${libPath}" \
> +        {} \;
> +    '';
> +

we should be able to use `autoPatchelfHook` here. if we do, these dependencies can just go into `buildInputs` and no other change is needed

```suggestion
  buildInputs = [
    pipewire
    libpulseaudio
    stdenv.cc.cc.lib
  ];
```

this change could also be made in other packages to simplify things a bit - though since i'm not familiar with them i can't guarantee it :p
