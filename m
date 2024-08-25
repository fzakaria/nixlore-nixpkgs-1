From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Sun, 25 Aug 2024 14:37:06 +0000
Message-ID: <324911.rc1730372322@nixpkgs.nixlore.dev>
In-Reply-To: <324911.rc1730371412@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev> <324911.rc1730371412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#discussion_r1730372322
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

I'll just stash the libvirt/virt-manager stuff and work on something more appropriate later. Interested users can set this up themselves anyway.

Currently testing another PR; as soon as it's done I'll switch back to this branch and update it.
