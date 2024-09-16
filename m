From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imgui: add pkgsCross.mingwW64 support
Date: Mon, 16 Sep 2024 13:02:30 +0000
Message-ID: <342271.rc1761106614@nixpkgs.nixlore.dev>
In-Reply-To: <342271.rc1760938071@nixpkgs.nixlore.dev>
References: <342271@nixpkgs.nixlore.dev> <342271.rc1760938071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342271#discussion_r1761106614
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glfw3/package.nix b/pkgs/by-name/gl/glfw3/package.nix
> @@ -26,7 +26,7 @@ stdenv.mkDerivation {
>      ./0009-Defer-setting-cursor-position-until-the-cursor-is-lo.patch
>    ];
>  
> -  propagatedBuildInputs = [ libGL ];
> +  propagatedBuildInputs = lib.optionals (!stdenv.hostPlatform.isWindows) [ libGL ];

EDIT: `pkg.meta.unsupported` uses `availableOn` hostPlatform under the hood so it's fine to use, I guess we're using the more explicit form because it's clearer when cross-compiling

~`meta.unsupported` isn't good to use with cross because it only uses one platform~
```
nix-repl> pkgsCross.mingwW64.pkgsHostTarget.libGL.meta.unsupported
true

nix-repl> pkgsCross.mingwW64.pkgsBuildHost.libGL.meta.unsupported
false
```

Instead, use `lib.meta.availableOn stdenv.hostPlatform libGL`

```
nix-repl> lib.meta.availableOn pkgsCross.mingwW64.stdenv.hostPlatform libGL
false
```

`availableOn` should be used whenever it works
