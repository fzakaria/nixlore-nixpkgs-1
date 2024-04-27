From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] darwin.libiconv: 50 -> 99 and move to pkgs/by-name
Date: Sat, 27 Apr 2024 13:32:34 +0000
Message-ID: <301354.rc1581831572@nixpkgs.nixlore.dev>
In-Reply-To: <301354.rc1581470170@nixpkgs.nixlore.dev>
References: <301354@nixpkgs.nixlore.dev> <301354.rc1581470170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301354#discussion_r1581831572
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ky/kyua/package.nix b/pkgs/by-name/ky/kyua/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +    autoreconfHook
> +    pkg-config
> +  ];
> +
> +  enableParallelBuilding = true;
> +
> +  env.NIX_CFLAGS_COMPILE =
> +    # UF_NOUNLINK is unsupported on Darwin, but define it anyway. Kyua builds, and the tests pass.

Presumably. This part can be dropped though since I ended up disabling the tests using this flag on Darwin because they were flakey.
