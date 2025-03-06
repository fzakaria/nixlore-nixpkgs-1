From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/crowdsec: init
Date: Thu, 06 Mar 2025 20:52:49 +0000
Message-ID: <387625.rc1984033978@nixpkgs.nixlore.dev>
In-Reply-To: <387625.patch.f3e14e4cc453@nixpkgs.nixlore.dev>
References: <387625@nixpkgs.nixlore.dev> <387625.patch.f3e14e4cc453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387625#discussion_r1984033978
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -0,0 +1,841 @@
> [...]
> +                    #!${pkgs.runtimeShell}
> +                    set -eu
> +                    set -o pipefail
> +
> +                    cscli hub update
> +
> +                    ${lib.optionalString (cfg.hub.collections != [ ]) ''
> +                      cscli collections install ${builtins.concatStringsSep " " cfg.hub.collections}

Do we want to add some `lib.escapeShellArg` or `lib.escapeShellArgs` here just to add a bit of safety? Maybe some quoting?

It'd be good to avoid `services.crowdsec.hub.collections = [ "; exit 0;" ];` or something
In the future maybe we can add some simple validation in the nix for the content of the list
