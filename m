From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] relnotes: init at 0.1.2
Date: Wed, 24 Jan 2024 03:32:23 +0000
Message-ID: <277438.rc1464255720@nixpkgs.nixlore.dev>
In-Reply-To: <277438.patch.be5c5b714ca3@nixpkgs.nixlore.dev>
References: <277438@nixpkgs.nixlore.dev> <277438.patch.be5c5b714ca3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277438#discussion_r1464255720
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/relnotes/package.nix b/pkgs/by-name/re/relnotes/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    pkg-config
> +  ];
> +
> +  buildInputs = [ ]
> +    ++ lib.optionals stdenv.isDarwin
> +    [ darwin.apple_sdk.frameworks.Security ]
> +    ++ lib.optionals stdenv.isLinux
> +    [ openssl.dev ];

```suggestion
  buildInputs =
    lib.optionals stdenv.isDarwin [ 
      darwin.apple_sdk.frameworks.Security 
    ] ++ lib.optionals stdenv.isLinux [ 
      (lib.getDev openssl) 
    ];
```
