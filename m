From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/crowdsec: init
Date: Sat, 08 Mar 2025 03:33:58 +0000
Message-ID: <387625.rc1985964863@nixpkgs.nixlore.dev>
In-Reply-To: <387625.rc1984982069@nixpkgs.nixlore.dev>
References: <387625@nixpkgs.nixlore.dev> <387625.rc1984982069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387625#discussion_r1985964863
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -0,0 +1,841 @@
> [...]
> +          (lib.attrsets.getOutput "patterns" pkg)
> +        ];
> +      };
> +
> +      pkg = cfg.package;
> +
> +      cscli = pkgs.writeScriptBin "cscli" ''
> +        #!${pkgs.runtimeShell}

Yep, replacing `crowdsec` with `${cfg.user}` should do the trick. If we don't place the configuration file in `/etc` a `-c ${cfg.settings}` would also be appropriate,
