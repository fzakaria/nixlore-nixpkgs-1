From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomboy-ng: init at 0.40
Date: Mon, 21 Oct 2024 15:30:18 +0000
Message-ID: <318263.rc1809046698@nixpkgs.nixlore.dev>
In-Reply-To: <318263.patch.187dff008976@nixpkgs.nixlore.dev>
References: <318263@nixpkgs.nixlore.dev> <318263.patch.187dff008976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318263#discussion_r1809046698
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tomboy-ng/package.nix b/pkgs/by-name/to/tomboy-ng/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +    at-spi2-atk
> +    xorg.libX11
> +    libnotify
> +  ];
> +
> +  patches = [ ./simplify-build-script.patch ];
> +
> +  preBuild = "ln -s ${finalAttrs.kcontrols} kcontrols";

This should be done in postPatch
