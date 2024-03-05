From: "pcasaretto" <pcasaretto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] corretto: fix Darwin build
Date: Tue, 05 Mar 2024 11:26:41 +0000
Message-ID: <290808.rc1512665356@nixpkgs.nixlore.dev>
In-Reply-To: <290808.rc1511807613@nixpkgs.nixlore.dev>
References: <290808@nixpkgs.nixlore.dev> <290808.rc1511807613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290808#discussion_r1512665356
X-GitHub-Login: pcasaretto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/corretto/mk-corretto.nix b/pkgs/development/compilers/corretto/mk-corretto.nix
> @@ -21,14 +27,34 @@ let
> [...]
> +      ++
> +      metalFrameworks
> +    );
> +
> +  configurePhase = ''
> +    runHook preConfigure
> +
> +    bash configure --with-xcode-path=$(xcode-select -p)

Agreed. In my current local iteration I'm using something similar.

```
      export EXTRA_CORRETTO_CONFIG_OPTIONS="--with-xcode-path=$(xcode-select -p) --disable-precompiled-headers"
      gradle -Pcorretto.extra_config="$EXTRA_CORRETTO_CONFIG_OPTIONS" --console=plain --no-daemon ${task}
```
