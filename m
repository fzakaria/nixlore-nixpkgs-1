From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wpa_supplicant: Ensure the generated config isn't world-readable
Date: Sat, 20 Jan 2024 10:57:58 +0000
Message-ID: <267693.rc1460370947@nixpkgs.nixlore.dev>
In-Reply-To: <267693.rc1460349347@nixpkgs.nixlore.dev>
References: <267693@nixpkgs.nixlore.dev> <267693.rc1460349347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267693#discussion_r1460370947
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
> @@ -107,6 +107,10 @@ let
>        stopIfChanged = false;
>  
>        path = [ package ];
> +      # if `userControl.enable`, the supplicant automatically changes the permissions
> +      #  and owning group of the runtime dir; setting `umask` ensures the generated
> +      #  config file isn't readable (except to root);  see nixpkgs#267693
> +      serviceConfig.UMask = "066";

The first thing that comes to mind is that this also affects `mkdir` and we might want to create directories whose contents non-root users can access. But given that they won't be able to list them due to the read bit being masked out, I don't think it's super relevant.

At the same time, this prevents creation of executable filesystem nodes, but the executable mode would have to be specified explicitly anyway in the call to whichever syscall of the `open` family is used. I don't think it's likely that this would happen by accident, and don't think it _needs_ to be changed. But if you care a lot and want to open a PR you're welcome to :)
