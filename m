From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] litra: init at 2.3.1
Date: Fri, 23 May 2025 09:12:41 +0000
Message-ID: <408988.rc2104175469@nixpkgs.nixlore.dev>
In-Reply-To: <408988.patch.05600e8b4647@nixpkgs.nixlore.dev>
References: <408988@nixpkgs.nixlore.dev> <408988.patch.05600e8b4647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408988#discussion_r2104175469
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/litra-autotoggle.nix b/nixos/modules/services/hardware/litra-autotoggle.nix
> @@ -0,0 +1,73 @@
> [...]
> +      cfg.pacakge
> +    ];
> +
> +    systemd.services.litra-autotoggle = {
> +      description = "Turn your Logitech Litra device on when your webcam turns on";
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = {

We should add some hardening flags. There's a tool called `shh` now that generates a set of flags, and then you can add them here, like this: https://github.com/NixOS/nixpkgs/blob/710864bba874e8c0ab949ef6cd752597519e180f/nixos/modules/services/web-apps/whoami.nix#L53-L86.

Make sure to check functionality afterwards!
