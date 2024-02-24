From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] homepage-dashboard: support local icons
Date: Sat, 24 Feb 2024 19:15:56 +0000
Message-ID: <291208.rc1501684583@nixpkgs.nixlore.dev>
In-Reply-To: <291208.patch.309e8bc547ff@nixpkgs.nixlore.dev>
References: <291208@nixpkgs.nixlore.dev> <291208.patch.309e8bc547ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291208#discussion_r1501684583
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

So home-dashboard checks these local paths before generating URLs to the dashboard-icons repo on github (which requires internet access)? No other config needed?
