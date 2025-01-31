From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-dawn: init at chromium/6988
Date: Fri, 31 Jan 2025 14:03:58 +0000
Message-ID: <378114.rc1937370922@nixpkgs.nixlore.dev>
In-Reply-To: <378114.patch.c9e6e65a2139@nixpkgs.nixlore.dev>
References: <378114@nixpkgs.nixlore.dev> <378114.patch.c9e6e65a2139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378114#discussion_r1937370922
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/google-dawn/package.nix b/pkgs/by-name/go/google-dawn/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +    "-DTINT_BUILD_TESTS=OFF"
> +    "-DDAWN_ENABLE_INSTALL=ON"
> +    "-DDAWN_BUILD_MONOLITHIC_LIBRARY=ON"
> +  ];
> +
> +  unpackPhase =
> +    ''
> +      chmod +w $NIX_BUILD_TOP

```suggestion
    ''
    	runHook preUnpack
      chmod +w $NIX_BUILD_TOP
```
