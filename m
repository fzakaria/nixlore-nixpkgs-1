From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] littlegptracker: 0-unstable-2020-11-26 -> 1.4.2
Date: Fri, 22 Nov 2024 16:38:50 +0000
Message-ID: <352617.rc1854256513@nixpkgs.nixlore.dev>
In-Reply-To: <352617.patch.f043602b93f8@nixpkgs.nixlore.dev>
References: <352617@nixpkgs.nixlore.dev> <352617.patch.f043602b93f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352617#discussion_r1854256513
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/littlegptracker/default.nix b/pkgs/applications/audio/littlegptracker/default.nix
> @@ -1,75 +1,64 @@
> [...]
> +    hash = "sha256-1uXC5nJ63YguQuNIkuK0yx9lmrMBqw0WdlmCV8o11cE=";
>    };
>  
> +  nativeBuildInputs = [ pkg-config python ];
>    buildInputs = [
> -    SDL
> +    SDL2
> +    alsa-lib

Doesn't eval on darwin because of alsa-lib, let's fix that:

```suggestion
  ] ++
  lib.optional (lib.meta.availableOn stdenv.hostPlatform alsa-lib) alsa-lib
```
