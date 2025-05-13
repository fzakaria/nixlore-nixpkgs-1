From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: finish moving to `by-name`; refactor
Date: Tue, 13 May 2025 10:06:33 +0000
Message-ID: <406638.rc2086435934@nixpkgs.nixlore.dev>
In-Reply-To: <406638.patch.5c3b43ab65a7@nixpkgs.nixlore.dev>
References: <406638@nixpkgs.nixlore.dev> <406638.patch.5c3b43ab65a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406638#discussion_r2086435934
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
> @@ -1,22 +1,388 @@
> [...]
> +      ncurses
> +      xz
> +      yajl
> +      zlib
> +      zstd
> +    ]
> +    ++ optional withFlask checkpolicy
> +    ++ optional (versionOlder finalAttrs.version "4.19") systemdMinimal;

Minor suggestion:

```suggestion
    ++ optionals withFlask [
      checkpolicy
    ] ++ optionals (versionOlder finalAttrs.version "4.19") [
    systemdMinimal
    ];
```
