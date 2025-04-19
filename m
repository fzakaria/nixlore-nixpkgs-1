From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chasemapper: init at 1.5.3
Date: Sat, 19 Apr 2025 21:47:56 +0000
Message-ID: <400088.rc2051586929@nixpkgs.nixlore.dev>
In-Reply-To: <400088.patch.3cdb4eceaaa8@nixpkgs.nixlore.dev>
References: <400088@nixpkgs.nixlore.dev> <400088.patch.3cdb4eceaaa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400088#discussion_r2051586929
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cusf-predictor-wrapper/package.nix b/pkgs/by-name/cu/cusf-predictor-wrapper/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    cmake
> +    pkg-config
> +    glib
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp pred $out/bin/cusf_predictor_wrapper

```suggestion
    installShellFiles
  ];

  installPhase = ''
    mv pred cusf_predictor_wrapper
    installBin cusf_predictor_wrapper
```
