From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] positron-bin: init at 2024.11.0-116
Date: Sun, 27 Oct 2024 23:59:37 +0000
Message-ID: <345140.rc1818219792@nixpkgs.nixlore.dev>
In-Reply-To: <345140.r2397669897@nixpkgs.nixlore.dev>
References: <345140@nixpkgs.nixlore.dev> <345140.r2397669897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345140#discussion_r1818219792
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/positron/package.nix b/pkgs/by-name/po/positron/package.nix
> @@ -0,0 +1,131 @@
> [...]
> +    # Needed to fix the "Zygote could not fork" error.
> +    (lib.getLib systemd)
> +  ];
> +
> +  unpackPhase = lib.optionals stdenv.hostPlatform.isLinux ''
> +    dpkg-deb --fsys-tarfile $src | tar -x --no-same-owner
> +    mkdir -p $out/share
> +  '';

```suggestion
  unpackPhase = ''
    runHook preUnpack
    ${lib.optionals stdenv.hostPlatform.isLinux ''dpkg-deb --fsys-tarfile "$src" | tar -x --no-same-owner''}
    runHook postUnpack
  '';
```
