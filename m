From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos: replace activationScripts 2/x
Date: Wed, 29 Nov 2023 17:27:47 +0000
Message-ID: <267983.rc1409641198@nixpkgs.nixlore.dev>
In-Reply-To: <267983.patch.682cb1d64077@nixpkgs.nixlore.dev>
References: <267983@nixpkgs.nixlore.dev> <267983.patch.682cb1d64077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267983#discussion_r1409641198
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/vmware-host.nix b/nixos/modules/virtualisation/vmware-host.nix
> @@ -90,34 +90,42 @@ in
> [...]
> +          mv --no-target-directory "${wrapperDir}-tmp" "${wrapperDir}"
> +          rm --force --recursive "$old"
> +        else
> +          # For initial setup
> +          ln --symbolic "$wrapperDir" "${wrapperDir}"
> +        fi
> +      '';
> +    };

Future: I think this is a complicated version of `systemd.tmpfiles` `L+`.
