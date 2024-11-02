From: "tensor5" <tensor5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitbox: init at 4.46.3
Date: Sat, 02 Nov 2024 09:51:47 +0000
Message-ID: <267064.rc1826537316@nixpkgs.nixlore.dev>
In-Reply-To: <267064.rc1826528888@nixpkgs.nixlore.dev>
References: <267064@nixpkgs.nixlore.dev> <267064.rc1826528888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267064#discussion_r1826537316
X-GitHub-Login: tensor5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitbox/package.nix b/pkgs/by-name/bi/bitbox/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  patches = [
> +    ./genassets.patch
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace frontends/qt/resources/linux/usr/share/applications/bitbox.desktop \
> +        --replace-fail 'Exec=BitBox %u' 'Exec=bitbox %u'
> +  '';

[`genassets.sh`][1] has no shebang at all therefore it is left untouched by `patchShebangs`, resulting in:

```console
...
./genassets.sh
make: ./genassets.sh: No such file or directory
...
```

[1]: https://github.com/BitBoxSwiss/bitbox-wallet-app/blob/master/frontends/qt/genassets.sh
