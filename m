From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regina-normal: init at 7.4.1
Date: Mon, 10 Nov 2025 21:44:38 +0000
Message-ID: <423945.rc2512061329@nixpkgs.nixlore.dev>
In-Reply-To: <423945.patch.41d01e430f91@nixpkgs.nixlore.dev>
References: <423945@nixpkgs.nixlore.dev> <423945.patch.41d01e430f91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423945#discussion_r2512061329
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/regina-normal/package.nix b/pkgs/by-name/re/regina-normal/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +    # wrapQtAppsHook ignores files that are non-ELF executables
> +    wrapProgram $out/bin/regina-python \
> +      --set-default REGINA_PYLIBDIR $out/${python3.sitePackages}
> +  '';
> +
> +  doInstallCheck = true;
> +
> +  nativeInstallCheckInputs = lib.optionals stdenv.hostPlatform.isDarwin [ unixtools.locale ];

```suggestion
  nativeInstallCheckInputs = lib.optionals stdenv.hostPlatform.isDarwin [
    hexdump
    locale
  ];
```
It looks like `hexdump` might also be required?
