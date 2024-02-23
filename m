From: "expenses" <expenses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocl-icd: build for windows
Date: Fri, 23 Feb 2024 08:12:13 +0000
Message-ID: <290100.rc1500323290@nixpkgs.nixlore.dev>
In-Reply-To: <290100.rc1500263453@nixpkgs.nixlore.dev>
References: <290100@nixpkgs.nixlore.dev> <290100.rc1500263453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290100#discussion_r1500323290
X-GitHub-Login: expenses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ocl-icd/default.nix b/pkgs/development/libraries/ocl-icd/default.nix
> @@ -23,17 +24,22 @@ stdenv.mkDerivation rec {
>      ruby
>    ];
>  
> -  buildInputs = [ opencl-headers ];
> +  buildInputs = [ opencl-headers ]
> +    ++ lib.optionals stdenv.hostPlatform.isWindows [ windows.dlfcn ]
> +  ;

Yeah but then it's a question of whether you have
```
lib.optionals stdenv.hostPlatform.isWindows [ windows.dlfcn
];
```
(imbalanced)
or
```
lib.optionals stdenv.hostPlatform.isWindows [
  windows.dlfcn
];
```
(which possibly takes up too much space)

personally I'd love it if an autoformatter took over so I didn't have to think about this stuff.
