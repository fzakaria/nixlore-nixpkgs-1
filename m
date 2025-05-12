From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cosmic: allow users to exclude packages
Date: Mon, 12 May 2025 05:40:48 +0000
Message-ID: <401159.rc2083854814@nixpkgs.nixlore.dev>
In-Reply-To: <401159.rc2067402849@nixpkgs.nixlore.dev>
References: <401159@nixpkgs.nixlore.dev> <401159.rc2067402849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401159#discussion_r2083854814
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
> @@ -7,11 +7,39 @@
> [...]
> +      cosmic-workspaces-epoch
> +    ]
> +    ++ lib.optionals cfg.xwayland.enable [
> +      # Why would you want to enable XWayland but exclude the package
> +      # providing XWayland support? Doesn't make sense. Add `xwayland` to the
> +      # `corePkgs` list.
> +      xwayland
> +    ];

> I didn't mean to make xwayland excludable, I just think we can move it to outside the variable, to make the code cleaner

I don't follow. Move it where?
