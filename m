From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add gnat14Packages
Date: Sat, 03 Aug 2024 11:59:17 +0000
Message-ID: <313763.rc1702724495@nixpkgs.nixlore.dev>
In-Reply-To: <313763.patch.7438bb9b8dfd@nixpkgs.nixlore.dev>
References: <313763@nixpkgs.nixlore.dev> <313763.patch.7438bb9b8dfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313763#discussion_r1702724495
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ada-modules/gpr2/default.nix b/pkgs/development/ada-modules/gpr2/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    gnat
> +    gprbuild
> +  ];
> +
> +  makeFlags = [
> +    "prefix=$(out)"
> +    "GPR2KBDIR=${gprbuild}/share/gprconfig"
> +  ];

We should pass in this as well:

```suggestion
    "PROCESSORS=$(NIX_BUILD_CORES)"
    "ENABLE_SHARED=${if stdenv.hostPlatform.isStatic then "no" else "yes"}"
  ];
```

Other defaults in the makefile look reasonable.
