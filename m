From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dawarich: init at 0.37.3, nixos/dawarich: init
Date: Mon, 29 Sep 2025 13:31:01 +0000
Message-ID: <423867.rc2387980013@nixpkgs.nixlore.dev>
In-Reply-To: <423867.rc2375624399@nixpkgs.nixlore.dev>
References: <423867@nixpkgs.nixlore.dev> <423867.rc2375624399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423867#discussion_r2387980013
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dawarich.nix b/nixos/modules/services/web-apps/dawarich.nix
> @@ -0,0 +1,744 @@
> [...]
> +            SystemCallFilter = [
> +              ("~" + lib.concatStringsSep " " (systemCallsList ++ [ "@resources" ]))
> +              "@chown"
> +              "pipe"
> +              "pipe2"
> +            ];
> +          }
> +          // cfgService;

They're slightly different, but I've managed to unify them a bit
