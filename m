From: "EricWardner" <EricWardner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cypress: lowercase symbolic link
Date: Sat, 14 Sep 2024 20:16:28 +0000
Message-ID: <341694.rc1759802043@nixpkgs.nixlore.dev>
In-Reply-To: <341694.rc1759797605@nixpkgs.nixlore.dev>
References: <341694@nixpkgs.nixlore.dev> <341694.rc1759797605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341694#discussion_r1759802043
X-GitHub-Login: EricWardner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/cypress/default.nix b/pkgs/development/web/cypress/default.nix
> @@ -39,7 +40,7 @@ in stdenv.mkDerivation rec {
>    # don't remove runtime deps
>    dontPatchELF = true;
>  
> -  nativeBuildInputs = [ autoPatchelfHook wrapGAppsHook3 unzip ];
> +  nativeBuildInputs = [ autoPatchelfHook wrapGAppsHook3 unzip makeWrapper];

```
> Wrapping link: '/nix/store/ham2acsq0fmyl72vpsza6xhs8li9pz9q-cypress-13.13.2/bin/cypress'
> checking for references to /build/ in /nix/store/ham2acsq0fmyl72vpsza6xhs8li9pz9q-cypress-13.13.2...
> patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
> patching script interpreter paths in /nix/store/ham2acsq0fmyl72vpsza6xhs8li9pz9q-cypress-13.13.2
> /nix/store/ham2acsq0fmyl72vpsza6xhs8li9pz9q-cypress-13.13.2/opt/cypress/resources/app/node_modules/jake/bin/bash_completion.sh: interpreter direc…
> /nix/store/ham2acsq0fmyl72vpsza6xhs8li9pz9q-cypress-13.13.2/opt/cypress/resources/app/node_modules/open/xdg-open: interpreter directive changed f…
> /nix/store/ham2acsq0fmyl72vpsza6xhs8li9pz9q-cypress-13.13.2/opt/cypress/resources/app/node_modules/fluent-ffmpeg/tools/test-travis.sh: interprete…
> /nix/store/ham2acsq0fmyl72vpsza6xhs8li9pz9q-cypress-13.13.2/opt/cypress/resources/app/node_modules/better-sqlite3/deps/download.sh: interpreter d…
> stripping (with command strip and flags -S -p) in  /nix/store/ham2acsq0fmyl72vpsza6xhs8li9pz9q-cypress-13.13.2/bin
> /nix/store/91d27rjqlhkzx7mhzxrir1jcr40nyc7p-stdenv-linux/setup: eval: line 228: unexpected EOF while looking for matching `''
```
