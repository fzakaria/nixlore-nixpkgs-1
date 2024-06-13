From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ananicy-cpp: support wrapped applications
Date: Thu, 13 Jun 2024 22:58:54 +0000
Message-ID: <319634.rc1639028642@nixpkgs.nixlore.dev>
In-Reply-To: <319634.patch.3565fd8bf698@nixpkgs.nixlore.dev>
References: <319634@nixpkgs.nixlore.dev> <319634.patch.3565fd8bf698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319634#discussion_r1639028642
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ananicy-cpp/package.nix b/pkgs/by-name/an/ananicy-cpp/package.nix
> @@ -33,7 +34,8 @@ clangStdenv.mkDerivation rec {
>        url = "https://gitlab.com/ananicy-cpp/ananicy-cpp/-/commit/6ea2dccceec39b6c4913f617dad81d859aa20f24.patch";
>        hash = "sha256-C+7x/VpVwewXEPwibi7GxGfjuhDkhcjTyGbZHlYL2Bs=";
>      })
> -  ];
> +  ]
> +  ++ lib.optional wrapperSupport ./match-wrappers.patch;

Let's just always add it
