From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/munin: fix two issues with extraAutoPlugins
Date: Thu, 19 Oct 2023 13:09:09 +0000
Message-ID: <261544.rc1365505214@nixpkgs.nixlore.dev>
In-Reply-To: <261544.rc1364956285@nixpkgs.nixlore.dev>
References: <261544@nixpkgs.nixlore.dev> <261544.rc1364956285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261544#discussion_r1365505214
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/munin.nix b/nixos/modules/services/monitoring/munin.nix
> @@ -375,7 +372,7 @@ in
>  
>      # Munin is hardcoded to use DejaVu Mono and the graphs come out wrong if
>      # it's not available.
> -    fonts.packages = [ pkgs.dejavu_fonts ];
> +    fonts.fonts = [ pkgs.dejavu_fonts ];  # fonts.packages in unstable, but fonts.fonts in 2305

This is what I get for using `git add` without `-p` late at night -- that change shouldn't be merged, it's a local change to let my (nixos-23.03) systems load this (nixos-unstable) module.

I'll revert that, and I also found another munin-module bug related to `internAndFixPlugins` that I want to get a fix for into this branch later this afternoon.
