From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vowpal-wabbit: 9.6.0 -> 9.10.0
Date: Thu, 20 Mar 2025 03:06:29 +0000
Message-ID: <388553.rc2004739360@nixpkgs.nixlore.dev>
In-Reply-To: <388553.patch.91fd2015ef2d@nixpkgs.nixlore.dev>
References: <388553@nixpkgs.nixlore.dev> <388553.patch.91fd2015ef2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388553#discussion_r2004739360
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/vowpal-wabbit/package.nix b/pkgs/by-name/vo/vowpal-wabbit/package.nix
> @@ -13,32 +12,22 @@
> [...]
> -      hash = "sha256-JAuLDe5JtlE7/043RSIKM20Qr77rmuE0rVg/DGc95MY=";
> -    })
> -  ];
> +  postPatch = ''
> +    substituteInPlace CMakeLists.txt \
> +      --replace-fail "set(VW_CXX_STANDARD 11)" "set(VW_CXX_STANDARD 14)"
> +    substituteInPlace ext_libs/ext_libs.cmake \
> +      --replace-fail "add_library(RapidJSON INTERFACE)" ""

Please add a comment why this is needed
