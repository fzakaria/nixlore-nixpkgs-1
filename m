From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/crowdsec: init
Date: Sun, 23 Mar 2025 16:48:24 +0000
Message-ID: <387625.rc2009164125@nixpkgs.nixlore.dev>
In-Reply-To: <387625.rc1984972602@nixpkgs.nixlore.dev>
References: <387625@nixpkgs.nixlore.dev> <387625.rc1984972602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387625#discussion_r2009164125
X-GitHub-Login: TLATER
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

Yeah, so, what I mean is you should use the upstream service, and then use systemd's built-in overrides feature which is [supported by the systemd NixOS module](https://search.nixos.org/options?channel=24.11&show=systemd.services.%3Cname%3E.overrideStrategy&from=0&size=50&sort=relevance&type=packages&query=systemd.services+override).

This allows just using the upstream service definition so we don't have to duplicate that code, while changing anything that needs to be changed for NixOS (or more normal distribution) purposes.

In practice this'd look like so: https://gitea.tlater.net/tlaternet/tlaternet-server/src/branch/master/modules/crowdsec/default.nix#L359

... and a `systemd.packages = [ pkgs.crowdsec ]` somewhere, plus whatever other service settings you want to add downstream.
