From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma5: enable dconf by default
Date: Thu, 16 Nov 2023 23:31:59 +0000
Message-ID: <266234.rc1396498114@nixpkgs.nixlore.dev>
In-Reply-To: <266234.patch.84e51c525d6a@nixpkgs.nixlore.dev>
References: <266234@nixpkgs.nixlore.dev> <266234.patch.84e51c525d6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266234#discussion_r1396498114
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
> @@ -338,8 +338,10 @@ in
>  
>        # Enable helpful DBus services.
>        services.accounts-daemon.enable = true;
> +      programs.dconf.enable = true;
>        # when changing an account picture the accounts-daemon reads a temporary file containing the image which systemsettings5 may place under /tmp
>        systemd.services.accounts-daemon.serviceConfig.PrivateTmp = false;
> +      services.gnome.glib-networking.enable = true;

I think every program that is not working without this is missing something in its wrapper.
