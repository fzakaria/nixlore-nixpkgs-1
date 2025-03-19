From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] _1password-gui: Allow Linux and Darwin versions to move separately
Date: Wed, 19 Mar 2025 18:19:55 +0000
Message-ID: <390872.rc2003982444@nixpkgs.nixlore.dev>
In-Reply-To: <390872.rc2003977265@nixpkgs.nixlore.dev>
References: <390872@nixpkgs.nixlore.dev> <390872.rc2003977265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390872#discussion_r2003982444
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/1password-gui/default.nix b/pkgs/applications/misc/1password-gui/default.nix
> @@ -12,7 +12,8 @@ let
>    pname = "1password";
>  
>    versions = builtins.fromJSON (builtins.readFile ./versions.json);
> -  inherit (versions.${channel} or (throw "unknown channel ${channel}")) version;
> +  hostOs = if stdenv.hostPlatform.isLinux then "linux" else "darwin";

I think `hostPlaform` is accurate, it's what we're trying to build. 

>`buildPlatform`
>
>: The "build platform" is the platform on which a package is built. Once someone has a built package, or pre-built binary package, the build platform should not matter and can be ignored.
>
>`hostPlatform`
>
>: The "host platform" is the platform on which a package will be run. This is the simplest platform to understand, but also the one with the worst name.
>
>`targetPlatform`
>
>: The "target platform" attribute is, unlike the other two attributes, not actually fundamental to the process of building software. Instead, it is only relevant for compatibility with building certain specific compilers and build tools. It can be safely ignored for all other packages.
