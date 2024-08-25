From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Sun, 25 Aug 2024 14:46:26 +0000
Message-ID: <324911.rc1730374536@nixpkgs.nixlore.dev>
In-Reply-To: <324911.rc1730371412@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev> <324911.rc1730371412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#discussion_r1730374536
X-GitHub-Login: CertainLach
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

virt-manager itself does that for qemu:
https://github.com/NixOS/nixpkgs/blob/nixos-24.05/nixos/modules/programs/virt-manager.nix#L15-L26

So having that continues the trend "virt-manager lists all the available connections by default"
