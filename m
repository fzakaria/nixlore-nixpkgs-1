From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: verify udev rules using udevadm
Date: Thu, 08 May 2025 14:11:21 +0000
Message-ID: <404323.rc2079802990@nixpkgs.nixlore.dev>
In-Reply-To: <404323.rc2079712621@nixpkgs.nixlore.dev>
References: <404323@nixpkgs.nixlore.dev> <404323.rc2079712621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404323#discussion_r2079802990
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
> @@ -147,6 +151,9 @@ let
>            exit 1
>          fi
>  
> +        # Verify all the udev rules
> +        udevadm verify --resolve-names=never $out

And i suspect others would have more issues than that too. Merging breaking stuff like this doesn't feel right.... Flagging actual issues makes sense, but making brittle formatting issues hard throws feels wrong.
