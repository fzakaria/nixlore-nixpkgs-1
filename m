From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.libmatekbd: build with meson, fix cross compilation
Date: Tue, 30 Jul 2024 21:09:27 +0000
Message-ID: <330713.rc1697599515@nixpkgs.nixlore.dev>
In-Reply-To: <330713.rc1694343385@nixpkgs.nixlore.dev>
References: <330713@nixpkgs.nixlore.dev> <330713.rc1694343385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330713#discussion_r1697599515
X-GitHub-Login: romildo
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

`gitUpdater { odd-unstable = true; };`
