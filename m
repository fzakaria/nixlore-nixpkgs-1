From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imgui: add pkgsCross.mingwW64 support
Date: Mon, 16 Sep 2024 13:55:57 +0000
Message-ID: <342271.rc1761214056@nixpkgs.nixlore.dev>
In-Reply-To: <342271.rc1760938071@nixpkgs.nixlore.dev>
References: <342271@nixpkgs.nixlore.dev> <342271.rc1760938071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342271#discussion_r1761214056
X-GitHub-Login: SomeoneSerge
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

@Artturin indeed, I was meaning to suggest `meta.unsupported` as a shorthand to `availableOn`. The downside of this approach, on the other hand, which I'm referring to in https://github.com/NixOS/nixpkgs/pull/342271#discussion_r1760938071 and how I understand https://github.com/NixOS/nixpkgs/pull/342271#discussion_r1760992136 is that if somebody were to change the `platforms` of `libGL`, `imgui`'s and `glfw`'s `platform` would change silently.

With `!isWindows` the error would be: `libglvnd-... not available on requested platforms`.
With `availableOn` the error is: `imgui-... not available on requested platforms`.

IMO we really want the former:)
