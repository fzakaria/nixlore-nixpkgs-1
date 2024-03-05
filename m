From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] blender: cleanup
Date: Tue, 05 Mar 2024 14:46:48 +0000
Message-ID: <293514.rc1512955085@nixpkgs.nixlore.dev>
In-Reply-To: <293514.patch.c92e91b9f622@nixpkgs.nixlore.dev>
References: <293514@nixpkgs.nixlore.dev> <293514.patch.c92e91b9f622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293514#discussion_r1512955085
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -1,47 +1,108 @@
> [...]
>      # Blender uses private APIs, need to patch to expose them
>      patches = (old.patches or [ ]) ++ [ ./libdecor.patch ];
>    });
>  
> +  optix = fetchzip {
> +    # URL from https://gitlab.archlinux.org/archlinux/packaging/packages/blender/-/commit/333add667b43255dcb011215a2d2af48281e83cf#9b9baac1eb9b72790eef5540a1685306fc43fd6c_30_30
> +    url = "https://developer.download.nvidia.com/redist/optix/v7.3/OptiX-7.3.0-Include.zip";
> +    sha256 = "sha256-aMrp0Uff4c3ICRn4S6zedf6Q4Mc0/duBhKwKgYgMXVU=";

```suggestion
    hash = "sha256-aMrp0Uff4c3ICRn4S6zedf6Q4Mc0/duBhKwKgYgMXVU=";
```
