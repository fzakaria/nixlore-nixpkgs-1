From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lm4flash: init at 0.1.3
Date: Mon, 30 Dec 2024 13:09:18 +0000
Message-ID: <369386.rc1899533642@nixpkgs.nixlore.dev>
In-Reply-To: <369386.patch.a1210cfcaa12@nixpkgs.nixlore.dev>
References: <369386@nixpkgs.nixlore.dev> <369386.patch.a1210cfcaa12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369386#discussion_r1899533642
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lm/lm4flash/package.nix b/pkgs/by-name/lm/lm4flash/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  buildPhase = ''
> +    make release
> +  '';
> +  installPhase = ''
> +    make install PREFIX=$out
> +    mkdir -p "$out/etc/udev/rules.d"
> +    install -m644 "${stellaris-udev-rules}" "$out/etc/udev/rules.d/61.stellpad.rules"
> +  '';

For better or worse, the default behaviour of mkDerivation tries to work with `make`, so there's no need to manually call the `make` commands.
Also, you can use `-D` to automatically create the directory when using `install`

```suggestion
  buildFlags = [ "release" ];

  installFlags = [ "PREFIX=$(out)" ];

  postInstall = ''
    install -Dm644 "${stellaris-udev-rules}" "$out/etc/udev/rules.d/61.stellpad.rules"
  '';
```
