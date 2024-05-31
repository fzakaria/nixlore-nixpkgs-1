From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gnome-keyring: rewrite module and fix unlocking on GDM session login
Date: Fri, 31 May 2024 08:01:55 +0000
Message-ID: <315874.rc1621922350@nixpkgs.nixlore.dev>
In-Reply-To: <315874.patch.6bb516d45f2c@nixpkgs.nixlore.dev>
References: <315874@nixpkgs.nixlore.dev> <315874.patch.6bb516d45f2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315874#discussion_r1621922350
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gnome/gnome-keyring.nix b/nixos/modules/services/desktops/gnome/gnome-keyring.nix
> @@ -1,53 +1,48 @@
> [...]
> +    environment.systemPackages = with pkgs; [ gnome.gnome-keyring ];
>  
> -  ###### implementation
> -
> -  config = lib.mkIf config.services.gnome.gnome-keyring.enable {
> -
> -    environment.systemPackages = [ pkgs.gnome.gnome-keyring ];
> +    services.dbus.packages = with pkgs; [

`with` makes reference checking lazy so it can hide errors. I would avoid it here since it does not add much benefit here and actually makes the code slightly longer.
