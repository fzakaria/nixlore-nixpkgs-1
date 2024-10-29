From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] yuki-iptv: init at 0.0.15
Date: Tue, 29 Oct 2024 06:51:29 +0000
Message-ID: <351691.rc1820180955@nixpkgs.nixlore.dev>
In-Reply-To: <351691.patch.cabeb5a8c818@nixpkgs.nixlore.dev>
References: <351691@nixpkgs.nixlore.dev> <351691.patch.cabeb5a8c818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351691#discussion_r1820180955
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yu/yuki-iptv/package.nix b/pkgs/by-name/yu/yuki-iptv/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +      --replace __DEB_VERSION__ ${version}
> +
> +    substituteInPlace usr/bin/yuki-iptv \
> +      --replace "#!/bin/sh" "#!${bash}/bin/sh" \
> +      --replace "python3" "${python3}/bin/python3"
> +
> +    substituteInPlace usr/lib/yuki-iptv/thirdparty/mpv.py \
> +      --replace "ctypes.util.find_library('mpv')" "'${lib.makeLibraryPath [ mpv-unwrapped ]}/libmpv.so'"

```suggestion
      --replace "ctypes.util.find_library('mpv')" "'${lib.getLib mpv-unwrapped}/lib/libmpv.so'"
```

`lib.makeLibraryPath` is used for generating `path_a:path_b:path_c` for `LD_LIBRARY_PATH`
