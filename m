From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wpa_supplicant: Ensure the generated config isn't world-readable
Date: Sat, 20 Jan 2024 11:03:38 +0000
Message-ID: <267693.rc1460373712@nixpkgs.nixlore.dev>
In-Reply-To: <267693.rc1460349347@nixpkgs.nixlore.dev>
References: <267693@nixpkgs.nixlore.dev> <267693.rc1460349347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267693#discussion_r1460373712
X-GitHub-Login: bjornfor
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

Ok, thanks for the input.
