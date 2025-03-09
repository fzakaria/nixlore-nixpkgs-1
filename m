From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsmixer: init at 0.5.5
Date: Sun, 09 Mar 2025 09:43:25 +0000
Message-ID: <388391.rc1986267810@nixpkgs.nixlore.dev>
In-Reply-To: <388391.patch.f4d30027df04@nixpkgs.nixlore.dev>
References: <388391@nixpkgs.nixlore.dev> <388391.patch.f4d30027df04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388391#discussion_r1986267810
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rsmixer/package.nix b/pkgs/by-name/rs/rsmixer/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    pkg-config
> +    makeBinaryWrapper
> +  ];
> +  buildInputs = [ libpulseaudio ];
> +
> +  preFixup = ''
> +    wrapProgram $out/bin/rsmixer --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libpulseaudio ]}"
> +  '';

Is this necessary? The output binary already has it added to the runpath
```sh
$ readelf -d result/bin/.rsmixer-wrapped | grep RUNPATH
 0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/s9n2jwyg2766q2p51dgq0mdsl3cxfc2a-libpulseaudio-17.0/lib:/nix/store/6q2mknq81cyscjmkv72fpcsvan56qhmg-glibc-2.40-66/lib:/nix/store/2lhklm5aizx30qbw49acnrrzkj9lbmij-gcc-14-20241116-lib/lib]
```
