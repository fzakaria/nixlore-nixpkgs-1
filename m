From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dawarich: init at 0.37.3, nixos/dawarich: init
Date: Tue, 18 Nov 2025 15:47:43 +0000
Message-ID: <423867.rc2538721506@nixpkgs.nixlore.dev>
In-Reply-To: <423867.rc2535323249@nixpkgs.nixlore.dev>
References: <423867@nixpkgs.nixlore.dev> <423867.rc2535323249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423867#discussion_r2538721506
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dawarich.nix b/nixos/modules/services/web-apps/dawarich.nix
> @@ -0,0 +1,729 @@
> [...]
> +            SyslogIdentifier = "dawarich-init-dirs";
> +            # System Call Filtering
> +            SystemCallFilter = [ "~@resources" ] ++ systemCallFilter;
> +          }
> +          // cfgService;
> +
> +          after = [ "network.target" ];
> +        };

Can systemd-tmpfiles create files with contents from a command's output? I think it's only possible with static content, no?
