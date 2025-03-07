From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/crowdsec: init
Date: Fri, 07 Mar 2025 16:38:17 +0000
Message-ID: <387625.rc1985372617@nixpkgs.nixlore.dev>
In-Reply-To: <387625.rc1984982069@nixpkgs.nixlore.dev>
References: <387625@nixpkgs.nixlore.dev> <387625.rc1984982069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387625#discussion_r1985372617
X-GitHub-Login: 06kellyjac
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

`"$USER" != "crowdsec"` and `-u crowdsec` would also need to pull from the user set in `settings.crowdsec.user` no?
