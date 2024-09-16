From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imgui: add pkgsCross.mingwW64 support
Date: Mon, 16 Sep 2024 13:02:54 +0000
Message-ID: <342271.rc1761107175@nixpkgs.nixlore.dev>
In-Reply-To: <342271.rc1760938071@nixpkgs.nixlore.dev>
References: <342271@nixpkgs.nixlore.dev> <342271.rc1760938071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342271#discussion_r1761107175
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

```suggestion
  propagatedBuildInputs = lib.optionals (lib.meta.availableOn stdenv.hostPlatform libGL) [ libGL ];
```
