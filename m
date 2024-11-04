From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] taisei: 1.3.2 -> 1.4.2; modernize; add myself as maintainer
Date: Mon, 04 Nov 2024 22:37:27 +0000
Message-ID: <353696.rc1828486571@nixpkgs.nixlore.dev>
In-Reply-To: <353696.patch.23fd859f452b@nixpkgs.nixlore.dev>
References: <353696@nixpkgs.nixlore.dev> <353696.patch.23fd859f452b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353696#discussion_r1828486571
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taisei/package.nix b/pkgs/by-name/ta/taisei/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +  ];
> +
> +  mesonFlags = [
> +    (lib.mesonBool "b_lto" false)
> +    (lib.mesonEnable "install_macos_bundle" false)
> +    (lib.mesonEnable "install_relocatable" false)
> +    (lib.mesonEnable "shader_transpiler" false)
> +  ];

```suggestion
    (lib.mesonEnable "gamemode" stdenv.hostPlatform.isLinux)
  ];
```

by adding this and also putting the `gamemode` dependency behind `lib.optionals stdenv.hostPlatform.isLinux` the Darwin build will be fixed.

You could even add a `gamemodeSupport ? stdenv.hostPlatform.isLinux` at the top of the file and use `gamemodeSupport` as the condition. This way even on Linux it can be turned off.
