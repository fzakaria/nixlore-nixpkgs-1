From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autotier: init at 1.2.0, lib45d: init at 0.3.6, nixos/autotierfs: init module
Date: Sun, 27 Oct 2024 18:36:58 +0000
Message-ID: <335846.rc1818157273@nixpkgs.nixlore.dev>
In-Reply-To: <335846.patch.eb4087160241@nixpkgs.nixlore.dev>
References: <335846@nixpkgs.nixlore.dev> <335846.patch.eb4087160241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335846#discussion_r1818157273
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/autotierfs.nix b/nixos/modules/services/autotierfs.nix
> @@ -0,0 +1,82 @@
> [...]
> +        message = "Autotier needs a config file to know how to tier your paths.";
> +      }
> +    ];
> +
> +    system.fsPackages = [ cfg.package ];
> +
> +    systemd.tmpfiles.rules = [
> +      "L+ ${configPath}  - - - - ${configFile}"

Use `environment.etc."autotier.conf".source = configFile;` instead
