From: "transgwender" <transgwender@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-containers: Added flake option
Date: Tue, 03 Jun 2025 21:52:36 +0000
Message-ID: <413463.rc2124990511@nixpkgs.nixlore.dev>
In-Reply-To: <413463.rc2123130164@nixpkgs.nixlore.dev>
References: <413463@nixpkgs.nixlore.dev> <413463.rc2123130164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413463#discussion_r2124990511
X-GitHub-Login: transgwender
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
> @@ -1044,7 +1067,12 @@ in
> [...]
>              nameValuePair "${configurationDirectoryName}/${name}.conf" {
>                text = ''
> -                SYSTEM_PATH=${cfg.path}
> +                ${optionalString (cfg.flake == null) ''
> +                  SYSTEM_PATH=${cfg.path}
> +                ''}
> +                ${optionalString (cfg.flake != null) ''
> +                  FLAKE=${cfg.flake}

I am unsure about this, and someone with more knowledge would be required to weigh in on this. From what I can tell, the base nixos-container command just inserts it as is with: 
`push @conf, "FLAKE=$flake\n" if defined $flake;`
So I dont think so? Atleast when it comes to how its currently utilized. But it might be infact the case.
