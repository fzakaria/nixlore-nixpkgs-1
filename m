From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/auditd: support plugins
Date: Wed, 02 Jul 2025 06:20:46 +0000
Message-ID: <420043.rc2179213731@nixpkgs.nixlore.dev>
In-Reply-To: <420043.rc2178711072@nixpkgs.nixlore.dev>
References: <420043@nixpkgs.nixlore.dev> <420043.rc2178711072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420043#discussion_r2179213731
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

Yes, but i am not super sure how to do this better. I still want to allow for arbitrary plugins to be configurable, and these default plugins need to be configured *somewhere*.
