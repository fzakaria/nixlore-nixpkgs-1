From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kikoplay: init at 1.0.3
Date: Fri, 22 Nov 2024 08:07:46 +0000
Message-ID: <354929.rc1853443051@nixpkgs.nixlore.dev>
In-Reply-To: <354929.patch.0cd0e98df198@nixpkgs.nixlore.dev>
References: <354929@nixpkgs.nixlore.dev> <354929.patch.0cd0e98df198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354929#discussion_r1853443051
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kikoplay/package.nix b/pkgs/by-name/ki/kikoplay/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +    mpv
> +    qhttpengine
> +  ];
> +
> +  patches = [ ./change-install-path.patch ];
> +
> +  postPatch = ''
> +    sed -i "s|OUTPATH|$out|g" KikoPlay.pro

Please use substituteInPlace instead of sed.
