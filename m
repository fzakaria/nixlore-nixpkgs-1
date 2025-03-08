From: "M0ustach3" <M0ustach3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/crowdsec: init
Date: Sat, 08 Mar 2025 14:20:59 +0000
Message-ID: <387625.rc1986089785@nixpkgs.nixlore.dev>
In-Reply-To: <387625.rc1984972602@nixpkgs.nixlore.dev>
References: <387625@nixpkgs.nixlore.dev> <387625.rc1984972602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387625#discussion_r1986089785
X-GitHub-Login: M0ustach3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -0,0 +1,841 @@
> [...]
> +          Persistent = "yes";
> +          Unit = "crowdsec-update-hub.service";
> +        };
> +      };
> +      systemd.services =
> +        let
> +          sudo_doas =
> +            if config.security.doas.enable == true then "${pkgs.doas}/bin/doas" else "${pkgs.sudo}/bin/sudo";

I agree for the sudo hard-coding, I'm removing it from the code.

However, for the service configuration, I would suggest to not use the service configuration from upstream, as the service configuration directives are way too open for a security engine. The options defined in kampka 's service configuration are, IMHO, way better than upstream. I'm also not really a fan of "live" patching a file from upstream to change the different used paths in the service definition to comply with NixOs' locations. I am, however, going to put all the options specified in upstream in the Nix definition, as this was not the case and I thank you for pointing that out.

I'm however seeking additional feedback on this, as I'ts my first time contributing to nixpkgs, and first time writing Nix code at the same time, so I'm not at all a nix guru :)
