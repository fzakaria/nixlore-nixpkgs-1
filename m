From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/alsa: rebirth from the ashes
Date: Tue, 10 Dec 2024 11:49:43 +0000
Message-ID: <337345.rc1877954525@nixpkgs.nixlore.dev>
In-Reply-To: <337345.rc1877921649@nixpkgs.nixlore.dev>
References: <337345@nixpkgs.nixlore.dev> <337345.rc1877921649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337345#discussion_r1877954525
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/alsa.nix b/nixos/modules/services/audio/alsa.nix
> @@ -1,38 +1,439 @@
> [...]
>          Type = "oneshot";
>          RemainAfterExit = true;
> +        # Note: the service should never be restated, otherwise any
> +        # setting changed between the last `store` and now will be lost.
> +        # To prevent NixOS from starting it in case it has failed we
> +        # expand the exit codes considered successful
> +        SuccessExitStatus = [ 0 99 ];
>          ExecStartPre = "${pkgs.coreutils}/bin/mkdir -p /var/lib/alsa";

How do you order the service after tmpfiles having created the directory?
