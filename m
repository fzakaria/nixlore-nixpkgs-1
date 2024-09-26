From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql: some improvements to the derivation
Date: Thu, 26 Sep 2024 17:09:14 +0000
Message-ID: <344051.rc1777464492@nixpkgs.nixlore.dev>
In-Reply-To: <344051.rc1776599540@nixpkgs.nixlore.dev>
References: <344051@nixpkgs.nixlore.dev> <344051.rc1776599540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344051#discussion_r1777464492
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -102,16 +98,17 @@ let
> [...]
>        ++ lib.optionals zstdEnabled [ zstd ]
> -      ++ lib.optionals systemdSupport' [ systemdLibs ]
> +      ++ lib.optionals systemdSupport [ systemdLibs ]
>        ++ lib.optionals pythonSupport [ python3 ]
>        ++ lib.optionals gssSupport [ libkrb5 ]
>        ++ lib.optionals stdenv'.hostPlatform.isLinux [ linux-pam ]
> -      ++ lib.optionals (!stdenv'.hostPlatform.isDarwin) [ libossp_uuid ];
> +      ++ lib.optionals (!stdenv'.hostPlatform.isDarwin) [ e2fsprogs ];

So I just looked into that.. the whole point of using `libuuid` is that we don't need to use different deps for linux and darwin. I must have messed up a rebase, because the `e2fsprogs` was supposed to go away!

Thus, I removed `e2fsprogs` entirely. The darwin build still says this:

```
checking for uuid_generate... yes
...
checking uuid/uuid.h usability... yes
checking uuid/uuid.h presence... yes
checking for uuid/uuid.h... yes
```

And builds successfully. Mission accomplished :)

Thanks for catching that!
