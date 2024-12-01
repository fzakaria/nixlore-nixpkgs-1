From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srs: init at 5.0-r2
Date: Sun, 01 Dec 2024 10:27:59 +0000
Message-ID: <302611.rc1864815368@nixpkgs.nixlore.dev>
In-Reply-To: <302611.patch.7cd9f4198c91@nixpkgs.nixlore.dev>
References: <302611@nixpkgs.nixlore.dev> <302611.patch.7cd9f4198c91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302611#discussion_r1864815368
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sr/srs/package.nix b/pkgs/by-name/sr/srs/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  configureFlags = [] ++ lib.optionals stdenv.isLinux ["--generic-linux=on"];
> +
> +  prePatch = ''
> +    substituteInPlace 3rdparty/openssl-1.1-fit/config \
> +      --replace-fail '/usr/bin/env' '${coreutils}/bin/env'
> +
> +    substituteInPlace 3rdparty/srt-1-fit/configure \
> +      --replace-fail '#!/usr/bin/tclsh' '#!${tcl}/bin/tclsh'

```suggestion
    patchShebangs --build 3rdparty/srt-1-fit/configure
```
