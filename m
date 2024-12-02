From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bellepoule: init at 5.5
Date: Mon, 02 Dec 2024 06:24:05 +0000
Message-ID: <264799.rc1865288359@nixpkgs.nixlore.dev>
In-Reply-To: <264799.patch.0118153bb815@nixpkgs.nixlore.dev>
References: <264799@nixpkgs.nixlore.dev> <264799.patch.0118153bb815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264799#discussion_r1865288359
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bellepoule/package.nix b/pkgs/by-name/be/bellepoule/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +    ./empty-advertiser_ids.patch
> +    # webkit-1.0 is optional and can be disabled in the MakeFile (only used for Twitter / Facebook authorization).
> +    ./remove-webkit.patch
> +  ];
> +
> +  # Use system php
> +  postPatch = ''
> +    sed -i -e "s#php7.0#${php82}/bin/php#g" ./sources/common/network/web_server.cpp

Please use substituteInPlace instead
