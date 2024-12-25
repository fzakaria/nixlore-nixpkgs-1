From: "ShadowApex" <ShadowApex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] powerstation: init at 0.4.2
Date: Wed, 25 Dec 2024 17:10:08 +0000
Message-ID: <367781.rc1897429046@nixpkgs.nixlore.dev>
In-Reply-To: <367781.rc1897012307@nixpkgs.nixlore.dev>
References: <367781@nixpkgs.nixlore.dev> <367781.rc1897012307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367781#discussion_r1897429046
X-GitHub-Login: ShadowApex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/powerstation.nix b/nixos/modules/services/hardware/powerstation.nix
> @@ -0,0 +1,37 @@
> [...]
> +      after = [ "graphical-session.target" ];
> +      environment = {
> +        XDG_DATA_DIRS = "/run/current-system/sw/share";
> +      };
> +
> +      serviceConfig = {
> +        User = "root";
> +        Group = "root";

Not easily. PowerStation uses several sysfs kernel interfaces in order to manage the GPU TDP and CPU features.
