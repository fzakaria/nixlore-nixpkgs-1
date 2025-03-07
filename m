From: "M0ustach3" <M0ustach3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/crowdsec: init
Date: Fri, 07 Mar 2025 09:04:47 +0000
Message-ID: <387625.rc1984699057@nixpkgs.nixlore.dev>
In-Reply-To: <387625.rc1984033978@nixpkgs.nixlore.dev>
References: <387625@nixpkgs.nixlore.dev> <387625.rc1984033978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387625#discussion_r1984699057
X-GitHub-Login: M0ustach3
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

You're right, this has been fixed
