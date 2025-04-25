From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chrome-pak-customizer: init at 2.0-unstable-2021-06-24
Date: Fri, 25 Apr 2025 15:29:35 +0000
Message-ID: <401482.rc2060461193@nixpkgs.nixlore.dev>
In-Reply-To: <401482.patch.58d181d4235b@nixpkgs.nixlore.dev>
References: <401482@nixpkgs.nixlore.dev> <401482.patch.58d181d4235b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401482#discussion_r2060461193
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chrome-pak-customizer/package.nix b/pkgs/by-name/ch/chrome-pak-customizer/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  ];
> +
> +  cmakeFlags = [ (lib.cmakeBool "LGPL" false) ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 pak $out/bin/pak

```suggestion
    ninja
    installShellFiles
  ];

  cmakeFlags = [ (lib.cmakeBool "LGPL" false) ];

  installPhase = ''
    runHook preInstall

    installBin pak
```
