From: "giomf" <giomf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cosmic: allow users to exclude packages
Date: Sat, 10 May 2025 06:57:33 +0000
Message-ID: <401159.rc2082982899@nixpkgs.nixlore.dev>
In-Reply-To: <401159.rc2067402849@nixpkgs.nixlore.dev>
References: <401159@nixpkgs.nixlore.dev> <401159.rc2067402849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401159#discussion_r2082982899
X-GitHub-Login: giomf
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

I agree with @HeitorAugustoLN but I think it really depends on how we define core packages.

~For example, `cosmic-files` or even the greeter will are not needed for a stable cosmic session, right?~

Edit: I just saw in [pop-os/cosmic-session](https://github.com/pop-os/cosmic-session/blob/80209d5aadcfc05803eaa5b5099a5db1550d3fb1/src/main.rs) that it is indeed needed...
