From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] homepage-dashboard: support local icons
Date: Sat, 24 Feb 2024 19:38:53 +0000
Message-ID: <291208.rc1501687408@nixpkgs.nixlore.dev>
In-Reply-To: <291208.rc1501684583@nixpkgs.nixlore.dev>
References: <291208@nixpkgs.nixlore.dev> <291208.rc1501684583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291208#discussion_r1501687408
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/homepage-dashboard/default.nix b/pkgs/servers/homepage-dashboard/default.nix
> @@ -9,8 +9,23 @@
> [...]
> +    hash = "sha256-s0Doh4j6CH66fZoQKMt4yc7aLStNFGMVoDp5dvs7+pk=";
> +  };
>  
> +  installLocalIcons = ''
> +    mkdir -p $out/share/homepage/public/icons
> +    cp ${dashboardIcons}/png/* $out/share/homepage/public/icons
> +    cp ${dashboardIcons}/svg/* $out/share/homepage/public/icons
> +    cp ${dashboardIcons}/LICENSE $out/share/homepage/public/icons/

Related, do you have any thoughts on how to add custom icons/images (also for offlline use)?

It seems upstream wants users to bind mount the images/icons over the home-dashboard publlic/icons (or images?) directory. I guess an option for that could be added to the NixOS module, but if it can be done at the derivation/package level I think that's better.

Some ideas I have for package parameters:
* `extraAssets ? []` -- list of derivations that contain `$out/share/homepage/public/{icons,images}` that get symlinked into homepage-dashboard $out?
* `extraIcons ? {}, extraImages ? {}` -- attrset of (basename_of_asset, path_to_asset)

Or maybe we don't need anything on nixpkgs side and users can `homepage-dashboard.overrideAttrs (old: { postInstall = (old.postInstall or "") + "...copy_extra_files..."; })`?

However, al of the above options require re-building homepage-dashboard. For injecting custom icons/images, a two-derivation configuration would be nice.
