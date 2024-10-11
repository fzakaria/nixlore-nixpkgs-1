From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] limo: init at 1.0.8.2; libloot: init at 0.24.1
Date: Fri, 11 Oct 2024 20:31:59 +0000
Message-ID: <342877.rc1797398771@nixpkgs.nixlore.dev>
In-Reply-To: <342877.rc1796284823@nixpkgs.nixlore.dev>
References: <342877@nixpkgs.nixlore.dev> <342877.rc1796284823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342877#discussion_r1797398771
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libloot/package.nix b/pkgs/by-name/li/libloot/package.nix
> @@ -0,0 +1,166 @@
> [...]
> +    (lib.cmakeFeature "ESPLUGIN_LIBRARIES" "esplugin_ffi")
> +    (lib.cmakeFeature "LIBLOADORDER_LIBRARIES" "loadorder_ffi")
> +    (lib.cmakeFeature "LCI_LIBRARIES" "loot_condition_interpreter_ffi")
> +  ];
> +
> +  postBuild = ''
> +    sphinx-build -b html ../docs docs/html
> +  '';

I also ended up adding a `withDocs` option, so that we don't depend on python.
This way we I was able to cross compile the library to aarch64-linux
