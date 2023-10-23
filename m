From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] certspotter: init at 0.17.0; nixos/certspotter: init
Date: Mon, 23 Oct 2023 19:33:29 +0000
Message-ID: <262915.rc1369181980@nixpkgs.nixlore.dev>
In-Reply-To: <262915.patch.f4aeeb9e81cc@nixpkgs.nixlore.dev>
References: <262915@nixpkgs.nixlore.dev> <262915.patch.f4aeeb9e81cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262915#discussion_r1369181980
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/certspotter.nix b/nixos/modules/services/monitoring/certspotter.nix
> @@ -0,0 +1,126 @@
> [...]
> +        Group = "certspotter";
> +        WorkingDirectory = "/var/lib/certspotter";
> +        ExecStart = "${pkgs.certspotter}/bin/certspotter -sendmail ${cfg.sendmailPath} ${lib.escapeShellArgs cfg.extraFlags}";
> +      };
> +    };
> +  };
> +
> +  meta.maintainers = with lib.maintainers; [ chayleaf ];

Could you also add a `meta.doc`?
