From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netcap: init at 0.6.11
Date: Fri, 06 Jun 2025 19:58:51 +0000
Message-ID: <414553.rc2132838914@nixpkgs.nixlore.dev>
In-Reply-To: <414553.patch.b59f175fc8c5@nixpkgs.nixlore.dev>
References: <414553@nixpkgs.nixlore.dev> <414553.patch.b59f175fc8c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414553#discussion_r2132838914
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netcap/ndpi_4_0.nix b/pkgs/by-name/ne/netcap/ndpi_4_0.nix
> @@ -0,0 +1,22 @@
> [...]
> +    sha256 = "0snzvlracc6s7r2pgdn0jqcc7nxjxzcivsa579h90g5ibhhplv5x";
> +  };
> +  configureScript = "./autogen.sh";
> +  nativeBuildInputs = (builtins.filter (x: x != autoreconfHook) finalAttrs.nativeBuildInputs) ++ [
> +    autoconf
> +    automake
> +  ];
> +})

Having autoreconfHook unecessarily should not cause harm or did you experience an error? Should we comment that?
