From: "expenses" <expenses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocl-icd: build for windows
Date: Fri, 23 Feb 2024 07:24:44 +0000
Message-ID: <290100.rc1500285762@nixpkgs.nixlore.dev>
In-Reply-To: <290100.rc1500263453@nixpkgs.nixlore.dev>
References: <290100@nixpkgs.nixlore.dev> <290100.rc1500263453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290100#discussion_r1500285762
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

I made that change in order to make future diffs cleaner (so that it's just +1/0 instead of +1/-1). But I'm happy to change it.
