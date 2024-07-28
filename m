From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.libmatekbd: build with meson, fix cross compilation
Date: Sun, 28 Jul 2024 21:52:53 +0000
Message-ID: <330713.rc1694343385@nixpkgs.nixlore.dev>
In-Reply-To: <330713.patch.649a482d9454@nixpkgs.nixlore.dev>
References: <330713@nixpkgs.nixlore.dev> <330713.patch.649a482d9454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330713#discussion_r1694343385
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/mate/libmatekbd/default.nix b/pkgs/desktops/mate/libmatekbd/default.nix
> @@ -1,35 +1,47 @@
> [...]
> +    gtk3
>      libxklavier
>    ];
>  
> -  enableParallelBuilding = true;
> -
> -  passthru.updateScript = mateUpdateScript { inherit pname; };
> +  passthru.updateScript = nix-update-script { };

Don't they do odd even stable?
