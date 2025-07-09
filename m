From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/auditd: support plugins
Date: Wed, 09 Jul 2025 14:14:10 +0000
Message-ID: <420043.rc2195149906@nixpkgs.nixlore.dev>
In-Reply-To: <420043.rc2178711072@nixpkgs.nixlore.dev>
References: <420043@nixpkgs.nixlore.dev> <420043.rc2178711072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420043#discussion_r2195149906
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/auditd.nix b/nixos/modules/security/auditd.nix
> @@ -170,6 +170,38 @@ in
> [...]
> +        ];
> +        config = { };
> +      };
> +      syslog = {
> +        path = lib.getExe' pkgs.audit "audisp-syslog";
> +        args = [ "LOG_INFO" ];
> +      };
> +    };

if there isn't a better way to do this, then this should be fine. Yes its not really introspectable, but without a solution its not actionable either
