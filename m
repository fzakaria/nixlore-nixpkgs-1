From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zoom-us: fix memory usage bug, add test, update
Date: Fri, 14 Feb 2025 17:40:39 +0000
Message-ID: <381281.rc1956513065@nixpkgs.nixlore.dev>
In-Reply-To: <381281.patch.40f959785961@nixpkgs.nixlore.dev>
References: <381281@nixpkgs.nixlore.dev> <381281.patch.40f959785961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381281#discussion_r1956513065
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zoom-us/test.nix b/pkgs/by-name/zo/zoom-us/test.nix
> @@ -0,0 +1,44 @@
> [...]
> +      xorg.xwininfo
> +      zoom-us
> +    ];
> +    text = ''
> +      function is_zoom_window_present {
> +        echo
> +        xwininfo -root -tree  \
> +            | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'  \

golly
