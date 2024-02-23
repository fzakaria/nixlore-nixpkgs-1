From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocl-icd: build for windows
Date: Fri, 23 Feb 2024 08:15:02 +0000
Message-ID: <290100.rc1500326142@nixpkgs.nixlore.dev>
In-Reply-To: <290100.rc1500263453@nixpkgs.nixlore.dev>
References: <290100@nixpkgs.nixlore.dev> <290100.rc1500263453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290100#discussion_r1500326142
X-GitHub-Login: kirillrdy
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

yes, it's in the works, we try for formatting not to slowdown merges, it's just some things seem too strange ( read "rare" )
