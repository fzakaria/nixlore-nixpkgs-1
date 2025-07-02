From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/auditd: support plugins
Date: Wed, 02 Jul 2025 18:37:19 +0000
Message-ID: <420043.rc2180744226@nixpkgs.nixlore.dev>
In-Reply-To: <420043.patch.ee774bb6244c@nixpkgs.nixlore.dev>
References: <420043@nixpkgs.nixlore.dev> <420043.patch.ee774bb6244c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420043#discussion_r2180744226
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/auditd.nix b/nixos/modules/security/auditd.nix
> @@ -4,15 +4,226 @@
> [...]
> +        type = lib.types.enum [ "always" ];
> +        default = "always";
> +        description = ''
> +          This  tells the dispatcher how the plugin wants to be run. There is only
> +          one valid option, `always`, which means the plugin is external and should
> +          always be run. The default is `always` since there are no more builtin plugins.
> +        '';
> +      };

Might as well go for a read-only option in that case.
