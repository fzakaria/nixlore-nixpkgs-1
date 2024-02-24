From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] homepage-dashboard: support local icons
Date: Sat, 24 Feb 2024 19:53:10 +0000
Message-ID: <291208.rc1501689089@nixpkgs.nixlore.dev>
In-Reply-To: <291208.rc1501684583@nixpkgs.nixlore.dev>
References: <291208@nixpkgs.nixlore.dev> <291208.rc1501684583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291208#discussion_r1501689089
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

> No, '/icons/' needs to be added to the icon path. 

I think it would be good to add a comment about that in the Nix expressions. Because I did not realize I need to make NixOS config changes to benefit from this PR.

Perhaps even a NixOS changelog entry, if you like.
