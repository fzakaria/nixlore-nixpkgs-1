From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/crowdsec: init
Date: Thu, 06 Mar 2025 20:54:33 +0000
Message-ID: <387625.rc1984035840@nixpkgs.nixlore.dev>
In-Reply-To: <387625.patch.f3e14e4cc453@nixpkgs.nixlore.dev>
References: <387625@nixpkgs.nixlore.dev> <387625.patch.f3e14e4cc453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387625#discussion_r1984035840
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -0,0 +1,841 @@
> [...]
> +                  script = pkgs.writeScriptBin "crowdsec-setup" ''
> +                    #!${pkgs.runtimeShell}
> +                    set -eu
> +                    set -o pipefail
> +
> +                    cscli hub update
> +
> +                    ${lib.optionalString (cfg.hub.collections != [ ]) ''

Nit but checking and adding content like this to the main script does mean it can end up with big empty space.
I'd say to either make it so the script is separate strings smushed together or add `# install collections` comment above the section so you could see what would have been in that empty space
