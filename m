From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdl3-ttf: init at 3.2.0, maintainers: add charain
Date: Sun, 16 Mar 2025 11:56:27 +0000
Message-ID: <390310.rc1997571924@nixpkgs.nixlore.dev>
In-Reply-To: <390310.patch.27dfabde2abc@nixpkgs.nixlore.dev>
References: <390310@nixpkgs.nixlore.dev> <390310.patch.27dfabde2abc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390310#discussion_r1997571924
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3-ttf/package.nix b/pkgs/by-name/sd/sdl3-ttf/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    (lib.cmakeBool "SDLTTF_PLUTOSVG" false)
> +  ];
> +
> +  passthru = {
> +    updateScript = gitUpdater { };
> +    tests.pkg-config = testers.hasPkgConfigModules {
> +      package = finalAttrs.finalPackage;
> +    };

A bit shorter
```suggestion
    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
```
