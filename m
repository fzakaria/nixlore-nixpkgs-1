From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/auditd: support plugins
Date: Sun, 03 Aug 2025 18:46:57 +0000
Message-ID: <420043.rc2250091238@nixpkgs.nixlore.dev>
In-Reply-To: <420043.rc2178711072@nixpkgs.nixlore.dev>
References: <420043@nixpkgs.nixlore.dev> <420043.rc2178711072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420043#discussion_r2250091238
X-GitHub-Login: nikstur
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

I think this is a good enough solution for now and definitely a significant improvement over the status quo.
