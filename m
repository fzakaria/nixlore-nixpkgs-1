From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasticity: init at 1.4.15
Date: Wed, 28 Feb 2024 22:50:17 +0000
Message-ID: <291443.rc1506769927@nixpkgs.nixlore.dev>
In-Reply-To: <291443.patch.58199db3877e@nixpkgs.nixlore.dev>
References: <291443@nixpkgs.nixlore.dev> <291443.patch.58199db3877e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291443#discussion_r1506769927
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plasticity/package.nix b/pkgs/by-name/pl/plasticity/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +    xorg.libXdamage
> +    xorg.libXext
> +    xorg.libXfixes
> +    xorg.libXrandr
> +    xorg.libXtst
> +  ];
> +
> +  runtimeDependencies = buildInputs ++ [systemd];

We do not want to add all those things to LD_LIBARY_PATH. Why is using autopatchelfHook not enough?
