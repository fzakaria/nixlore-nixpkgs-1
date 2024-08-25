From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Sun, 25 Aug 2024 14:48:43 +0000
Message-ID: <324911.rc1730375004@nixpkgs.nixlore.dev>
In-Reply-To: <324911.rc1730371412@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev> <324911.rc1730371412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#discussion_r1730375004
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/xen-dom0.nix b/nixos/modules/virtualisation/xen-dom0.nix
> @@ -224,229 +918,158 @@ in
> [...]
>  
> +    # Enable the xen:/// connection in virt-manager by default if the user has the module enabled.
> +    programs.dconf.profiles.user.databases = lib.mkDefault lib.lists.optional config.programs.virt-manager.enable {
> +      settings."org/virt-manager/virt-manager/connections" = {
> +        autoconnect = [ "xen:///system" ];
> +        uris = [ "xen:///system" ];
> +      };
> +    };

I think it's a better idea to merge these configurations by editing the virt-manager module. It'll also help whoever is maintaining virt-manager to know what modules are interacting with the dconf database.
