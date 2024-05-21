From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amarok: 2.9.71 -> 3.0.0
Date: Tue, 21 May 2024 08:24:09 +0000
Message-ID: <312550.rc1607869835@nixpkgs.nixlore.dev>
In-Reply-To: <312550.patch.c0c4913c7a77@nixpkgs.nixlore.dev>
References: <312550@nixpkgs.nixlore.dev> <312550.patch.c0c4913c7a77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312550#discussion_r1607869835
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/amarok/default.nix b/pkgs/applications/audio/amarok/default.nix
> @@ -1,23 +1,26 @@
> [...]
> +      in "mirror://kde/stable/${name}/${version}/${name}-${version}.tar.xz";
> +    sha256 = "sha256-FKh2eDBfrXagodrKVVpndf+mQuXrvMzs2R9JcJOZLBw=";
>    };
>  
>    outputs = [ "out" "doc" ];
>  
> -  nativeBuildInputs = [ extra-cmake-modules kdoctools ];
> +  nativeBuildInputs = [ extra-cmake-modules kdoctools wrapQtAppsHook ];

`wrapQtAppsHook` is needed here because we are now using `stdenv.mkDerivation` that does not inject it.
