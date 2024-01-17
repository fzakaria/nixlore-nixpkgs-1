From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Wed, 17 Jan 2024 13:29:10 +0000
Message-ID: <276866.rc1455565766@nixpkgs.nixlore.dev>
In-Reply-To: <276866.rc1453639982@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.rc1453639982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1455565766
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bupstash.nix b/nixos/modules/services/backup/bupstash.nix
> @@ -0,0 +1,378 @@
> [...]
> +
> +          path = [ pkgs.coreutils ];
> +
> +          script = ''
> +            echo "Running ${name} bupstash preHook"
> +
> +            ${job.preHook}
> +          '';

The issue is that when the `preHook` (or `postHook` for that matter) is empty, then the unit is considered invalid as no ExecStart not ExecStop is defined, the purpose of the echo was to give something to satisfy systemd. We could set the default value of the hooks to `sleep 0` I guess
