From: "lucasbergman" <lucasbergman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] moneydance: init at 2023.3_5064
Date: Sat, 27 Jan 2024 03:34:14 +0000
Message-ID: <283860.rc1468297158@nixpkgs.nixlore.dev>
In-Reply-To: <283860.rc1468226082@nixpkgs.nixlore.dev>
References: <283860@nixpkgs.nixlore.dev> <283860.rc1468226082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283860#discussion_r1468297158
X-GitHub-Login: lucasbergman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moneydance/package.nix b/pkgs/by-name/mo/moneydance/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +      "'${placeholder "out"}/libexec/*'" # single-quotes to protect '*' from the shell
> +      "Moneydance"
> +    ];
> +  in ''
> +    runHook preInstall
> +
> +    mkdir -p $out $out/bin
> +    dpkg -x $src $out

Tarball it is! Packaging from source would be wonderful, but it's unfree / no source available, alas.
