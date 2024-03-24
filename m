From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/sddm: allow running on wayland without xserver enabled
Date: Sun, 24 Mar 2024 16:15:01 +0000
Message-ID: <291913.rc1536854213@nixpkgs.nixlore.dev>
In-Reply-To: <291913.rc1531216665@nixpkgs.nixlore.dev>
References: <291913@nixpkgs.nixlore.dev> <291913.rc1531216665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291913#discussion_r1536854213
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
> @@ -327,106 +217,19 @@ in
> [...]
> -            { c = wmDefault; t = "- services.xserver.windowManager.default"; }
> -            ]))}
> -          Please use
> -            services.xserver.displayManager.defaultSession = "${defaultSessionFromLegacyOptions}";
> -          instead.
> -        ''
> -      ];
> +    services.displayManager.sessionData.wrapper = xsessionWrapper;

Fixed that in the latest force push. I don't really want to split the option right now.
