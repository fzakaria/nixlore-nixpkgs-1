From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/crowdsec: init
Date: Fri, 07 Mar 2025 12:32:52 +0000
Message-ID: <387625.rc1984982069@nixpkgs.nixlore.dev>
In-Reply-To: <387625.patch.f3e14e4cc453@nixpkgs.nixlore.dev>
References: <387625@nixpkgs.nixlore.dev> <387625.patch.f3e14e4cc453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387625#discussion_r1984982069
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

Besides the pointless double runtimeshell (~~`writeScrptBin` already adds~~ `writeShellScriptBin` would add that), the user of this script ends up wrong, causing permission issues if you don't use it carefully. In my module I took the approach that the `nextcloud` module takes:

```bash
export PATH="$PATH:${cfg.package}/bin/"

sudo=exec
if [ "$USER" != "crowdsec" ]; then
    sudo='exec /run/wrappers/bin/sudo -u crowdsec'
fi

$sudo ${cfg.package}/bin/cscli "$@"
```

That said, I'm not happy with that either, due to the reliance on sudo, and especially using the wrapper like this, but given other services do the same I think it's a lesser evil.
