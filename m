From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/sddm: allow running on wayland without xserver enabled
Date: Tue, 19 Mar 2024 22:45:36 +0000
Message-ID: <291913.rc1531216665@nixpkgs.nixlore.dev>
In-Reply-To: <291913.patch.476b8c276e2a@nixpkgs.nixlore.dev>
References: <291913@nixpkgs.nixlore.dev> <291913.patch.476b8c276e2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291913#discussion_r1531216665
X-GitHub-Login: Shawn8901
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

if i see it correctly that option does not exist, and should possibly still stay on the xserver variant.
Also the sddm does currently not eval, when running xserver enabled with the pr.

I did apply the following on top:

https://github.com/NixOS/nixpkgs/commit/160c8fcf4893ff7827f5a83676cebbedea14a584
