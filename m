From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] budgie.budgie-control-center: 1.3.0 -> 1.4.0
Date: Mon, 19 Feb 2024 13:14:33 +0000
Message-ID: <289788.rc1494533413@nixpkgs.nixlore.dev>
In-Reply-To: <289788.patch.b9c8b27f8955@nixpkgs.nixlore.dev>
References: <289788@nixpkgs.nixlore.dev> <289788.patch.b9c8b27f8955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289788#discussion_r1494533413
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/budgie.nix b/nixos/modules/services/x11/desktop-managers/budgie.nix
> @@ -39,6 +39,10 @@ let
>      '';
>      destination = "/share/gnome-background-properties/nixos.xml";
>    };
> +
> +  budgie-control-center = pkgs.budgie.budgie-control-center.override {
> +    enableSshSocket = config.services.openssh.startWhenNeeded;
> +  };

I doubt if hydra will build the `enableSshSocket = true;` one, probably fine considering the rebuild is small enough
