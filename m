From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Sun, 25 Aug 2024 13:56:33 +0000
Message-ID: <324911.rc1730360947@nixpkgs.nixlore.dev>
In-Reply-To: <324911.rc1730203231@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev> <324911.rc1730203231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#discussion_r1730360947
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/xen-dom0.nix b/nixos/modules/virtualisation/xen-dom0.nix
> @@ -224,229 +923,152 @@ in
>          (isYes "XEN_BALLOON")
>          (isYes "XEN_SCRUB_PAGES")
>        ];
> +    };
>  
> +    # Enable the xen:/// connection in virt-manager by default if the user has the module enabled.
> +    programs.dconf.profiles.user.databases = lib.lists.optional config.programs.virt-manager.enable [

I see that /usr/xen path gets embedded into generated config files, so it needs to be stable (/nix/store paths are not stable, they change with every update).
What about just creating symlinks from /run/current-system?
