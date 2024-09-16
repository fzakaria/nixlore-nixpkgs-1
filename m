From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imgui: add pkgsCross.mingwW64 support
Date: Mon, 16 Sep 2024 12:25:14 +0000
Message-ID: <342271.rc1761049365@nixpkgs.nixlore.dev>
In-Reply-To: <342271.rc1760938071@nixpkgs.nixlore.dev>
References: <342271@nixpkgs.nixlore.dev> <342271.rc1760938071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342271#discussion_r1761049365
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

Indeed, but the functional difference is that there could be more platforms that do not need/use libGL that would be unblocked by using `meta.unsupported`. Yet another option to consider is: `isUnix`
