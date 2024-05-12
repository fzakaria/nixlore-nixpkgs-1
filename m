From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazecor: add wayland support
Date: Sun, 12 May 2024 18:35:15 +0000
Message-ID: <295447.rc1597689205@nixpkgs.nixlore.dev>
In-Reply-To: <295447.patch.8d00345f2b76@nixpkgs.nixlore.dev>
References: <295447@nixpkgs.nixlore.dev> <295447.patch.8d00345f2b76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295447#discussion_r1597689205
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bazecor/default.nix b/pkgs/applications/misc/bazecor/default.nix
> @@ -17,34 +13,40 @@ appimageTools.wrapAppImage rec {
> [...]
>    #   services.udev.packages = [ pkgs.bazecor ];
>    # to allow non-root modifications to the keyboards.
>  
>    extraInstallCommands = ''
> -    install -m 444 -D ${src}/Bazecor.desktop -t $out/share/applications
> -    substituteInPlace $out/share/applications/Bazecor.desktop \
> -      --replace 'Exec=Bazecor' 'Exec=bazecor'
> +    ln -s $out/bin/${pname}-${version} $out/bin/${pname}

Is this symlink here necessary? It fails to build for me, but it works if I remove it

```console
bazecor> ln: failed to create symbolic link '/nix/store/646hz2r802p9rqf5m36rmy59m812njgj-bazecor-1.3.11/bin/bazecor': File exists
error: builder for '/nix/store/l2i6w62lzmpg8nq6p1a9yvwpqyf67g46-bazecor-1.3.11.drv' failed with exit code 1;
       last 1 log lines:
       > ln: failed to create symbolic link '/nix/store/646hz2r802p9rqf5m36rmy59m812njgj-bazecor-1.3.11/bin/bazecor': File exists
       For full logs, run 'nix log /nix/store/l2i6w62lzmpg8nq6p1a9yvwpqyf67g46-bazecor-1.3.11.drv'.
```
