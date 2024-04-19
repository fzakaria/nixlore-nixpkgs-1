From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/stirling-pdf: init module
Date: Fri, 19 Apr 2024 15:42:12 +0000
Message-ID: <305307.rc1572567932@nixpkgs.nixlore.dev>
In-Reply-To: <305307.patch.c372b264eadd@nixpkgs.nixlore.dev>
References: <305307@nixpkgs.nixlore.dev> <305307.patch.c372b264eadd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305307#discussion_r1572567932
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/stirling-pdf.nix b/nixos/modules/services/web-apps/stirling-pdf.nix
> @@ -0,0 +1,140 @@
> [...]
> +        EnvironmentFile = optional (cfg.environmentFile != null) cfg.environmentFile;
> +        ExecStart = getExe cfg.package;
> +        RuntimeDirectory = "stirling-pdf";
> +        StateDirectory = "stirling-pdf";
> +        SuccessExitStatus = 143;
> +        User = "stirling-pdf";
> +        WorkingDirectory = "/var/lib/stirling-pdf";
> +      };

Nit: this looks like a large attack surface (web service, lots of complex software in `PATH`, etc...), can we add some security options as suggested by `systemd-analyze security`?
