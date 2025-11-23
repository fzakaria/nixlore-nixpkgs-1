From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beekeeper-studio: 5.3.4 -> 5.5.3, add darwin support
Date: Sun, 23 Nov 2025 01:41:58 +0000
Message-ID: <416866.rc2553694127@nixpkgs.nixlore.dev>
In-Reply-To: <416866.patch.a97bbb6fe092@nixpkgs.nixlore.dev>
References: <416866@nixpkgs.nixlore.dev> <416866.patch.a97bbb6fe092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416866#discussion_r2553694127
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beekeeper-studio/package.nix b/pkgs/by-name/be/beekeeper-studio/package.nix
> @@ -86,23 +95,42 @@ stdenv.mkDerivation (finalAttrs: {
>      krb5
>    ];
>  
> -  runtimeDependencies = map lib.getLib [ systemd ];
> +  runtimeDependencies = lib.optionals stdenvNoCC.hostPlatform.isLinux (map lib.getLib [ systemd ]);

```suggestion
  runtimeDependencies = lib.optionals stdenvNoCC.hostPlatform.isLinux (lib.getLib systemd);
```
we don't need to run map on a one entry list
