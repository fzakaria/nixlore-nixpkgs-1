From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] viskores: init at 1.0.0
Date: Fri, 04 Jul 2025 04:06:07 +0000
Message-ID: <422203.rc2184280117@nixpkgs.nixlore.dev>
In-Reply-To: <422203.rc2184279686@nixpkgs.nixlore.dev>
References: <422203@nixpkgs.nixlore.dev> <422203.rc2184279686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422203#discussion_r2184280117
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/viskores/package.nix b/pkgs/by-name/vi/viskores/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    (lib.cmakeBool "Viskores_USE_DEFAULT_TYPES_FOR_VTK" true)
> +    (lib.cmakeFeature "Viskores_INSTALL_INCLUDE_DIR" "include")
> +    (lib.cmakeFeature "Viskores_INSTALL_CONFIG_DIR" "lib/cmake/viskores")
> +    (lib.cmakeFeature "Viskores_INSTALL_SHARE_DIR" "share/viskores")
> +  ];
> +
> +  postInstall = ''
> +    install -Dm 644 ../LICENSE.txt -t $out/share/licenses/${finalAttrs.pname}

and tbh instsalling the license like this may not even be necessary
