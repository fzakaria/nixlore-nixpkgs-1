From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] positron-bin: init at 2024.11.0-116
Date: Mon, 28 Oct 2024 21:01:56 +0000
Message-ID: <345140.rc1819757520@nixpkgs.nixlore.dev>
In-Reply-To: <345140.patch.2b295f648dfd@nixpkgs.nixlore.dev>
References: <345140@nixpkgs.nixlore.dev> <345140.patch.2b295f648dfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345140#discussion_r1819757520
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/positron-bin/package.nix b/pkgs/by-name/po/positron-bin/package.nix
> @@ -0,0 +1,139 @@
> [...]
> +    (lib.getLib systemd)
> +  ];
> +
> +  unpackPhase = ''
> +    runHook preUnpack
> +    ${builtins.toString (
> +      lib.optionals stdenv.hostPlatform.isLinux ''dpkg-deb --fsys-tarfile "$src" | tar -x --no-same-owner''
> +    )}

```suggestion
    ${lib.optionalString stdenv.hostPlatform.isLinux ''dpkg-deb --fsys-tarfile "$src" | tar -x --no-same-owner''}
```
This might resolve the list to string conversion error.
