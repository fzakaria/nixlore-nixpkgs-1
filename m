From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xppen_{3,4}: init at {3.4.9-240607,4.0.7-250117}; nixos/xppen: init
Date: Thu, 20 Feb 2025 16:17:12 +0000
Message-ID: <351647.rc1963905696@nixpkgs.nixlore.dev>
In-Reply-To: <351647.rc1963867250@nixpkgs.nixlore.dev>
References: <351647@nixpkgs.nixlore.dev> <351647.rc1963867250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351647#discussion_r1963905696
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/xppen/generic.nix b/pkgs/applications/misc/xppen/generic.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +    rm -r App/usr/lib/pentablet/{lib,platforms,PenTablet.sh}
> +    mkdir -p $out/{bin,usr}
> +    cp -r App/lib $out/lib
> +    cp -r App/usr/share $out/share
> +    cp -r App/usr/lib $out/usr/lib
> +
> +    sed -i 's#/usr/lib/pentablet#/var/lib/pentablet#g' $out/usr/lib/pentablet/PenTablet

`PenTablet` is a binary, I don't think it's possible to use here. This is a very hacky way that wouldn't be an issue if we'd create an FSHEnv for it, but IIRC last time that caused more issues than it solved. This is what happens with `substituteInPlace`:
```bash
xppen_4> consumeEntire(): ERROR: Input null bytes, won't process
```
I'll add a comment to make this clear.
