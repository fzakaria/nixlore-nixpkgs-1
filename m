From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] coyim: fix build on aarch64
Date: Mon, 21 Oct 2024 03:16:47 +0000
Message-ID: <350062.rc1808049653@nixpkgs.nixlore.dev>
In-Reply-To: <350062.rc1808049048@nixpkgs.nixlore.dev>
References: <350062@nixpkgs.nixlore.dev> <350062.rc1808049048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350062#discussion_r1808049653
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coyim/package.nix b/pkgs/by-name/co/coyim/package.nix
> @@ -24,16 +25,30 @@ buildGoModule {
> [...]
> +    glib
> +    cairo
> +    gdk-pixbuf
> +    gtk3
> +    adwaita-icon-theme
> +  ];
> +
> +  patchPhase = ''

Overriding `patchPhase` will ignore `patches`. Also you should add `runHook prePatch` and `runHook postPatch`.
