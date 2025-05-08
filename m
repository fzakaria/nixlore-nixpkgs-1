From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: verify udev rules using udevadm
Date: Thu, 08 May 2025 13:23:50 +0000
Message-ID: <404323.rc2079712621@nixpkgs.nixlore.dev>
In-Reply-To: <404323.patch.1278d56d716d@nixpkgs.nixlore.dev>
References: <404323@nixpkgs.nixlore.dev> <404323.patch.1278d56d716d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404323#discussion_r2079712621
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

```suggestion
        udevadm verify --resolve-names=never --no-style $out
```
I understand style is not syntax. verifying without style likely breaks less things, while keeping the purpose of checking validity? I might be misunderstanding something here though.
