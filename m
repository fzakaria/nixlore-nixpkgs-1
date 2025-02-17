From: "ZMon3y" <ZMon3y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gopro-tool: init at 0-unstable-2024-04-18
Date: Mon, 17 Feb 2025 14:53:13 +0000
Message-ID: <382151.rc1958369127@nixpkgs.nixlore.dev>
In-Reply-To: <382151.rc1956786250@nixpkgs.nixlore.dev>
References: <382151@nixpkgs.nixlore.dev> <382151.rc1956786250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382151#discussion_r1958369127
X-GitHub-Login: ZMon3y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6222,6 +6222,12 @@ with pkgs;
>  
>    dotnetPackages = recurseIntoAttrs (callPackage ./dotnet-packages.nix {});
>  
> +  gopro-tool = callPackage ../tools/video/gopro-tool {
> +    vlc = vlc.overrideAttrs (old: {
> +      buildInputs = old.buildInputs ++ [ x264 ];

The default vlc pkg in nixpkgs doesn't seem to have the x264 module which this script relies on.  Should I do this differently?
