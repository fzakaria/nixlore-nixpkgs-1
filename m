From: "jhol" <jhol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: add `CMD` override support to `streamNixShellImage`
Date: Sat, 08 Mar 2025 01:13:26 +0000
Message-ID: <387173.rc1985907165@nixpkgs.nixlore.dev>
In-Reply-To: <387173.patch.97e14a10acaf@nixpkgs.nixlore.dev>
References: <387173@nixpkgs.nixlore.dev> <387173.patch.97e14a10acaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387173#discussion_r1985907165
X-GitHub-Login: jhol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/images/dockertools.section.md b/doc/build-helpers/images/dockertools.section.md
> @@ -1486,6 +1494,100 @@ The environment in the image doesn't match `nix-shell` or `nix-build` exactly, a
> [...]
> +dockerTools.writeImageStream {
> +  stream = (dockerTools.streamNixShellImage {
> +    drv = hello;
> +  }).overrideAttrs (previousAttrs: {
> +    config = {
> +      Env = previousAttrs.config.Env ++ [ "LD_LIBRARY_PATH=${lib.makeLibraryPath [ stdenv.cc.cc.lib ]}" ];
> +    };
> +  });

This isn't right. Should it be something like this:

```
.override (prev: {
    config = prev.config // {
      Env = prev.config.Env ++ [ "LD_LIBRARY_PATH=${lib.makeLibraryPath [ stdenv.cc.cc.lib ]}" ];
    };
  });
```
