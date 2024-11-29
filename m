From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autobrr: init at 1.57.0
Date: Fri, 29 Nov 2024 09:09:48 +0000
Message-ID: <287593.rc1863195280@nixpkgs.nixlore.dev>
In-Reply-To: <287593.rc1863186193@nixpkgs.nixlore.dev>
References: <287593@nixpkgs.nixlore.dev> <287593.rc1863186193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287593#discussion_r1863195280
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/autobrr.nix b/nixos/modules/services/misc/autobrr.nix
> @@ -0,0 +1,76 @@
> [...]
> +        Type = "simple";
> +        DynamicUser = true;
> +        StateDirectory = "autobrr";
> +        StateDirectoryMode = "0700";
> +        ExecPreStart =
> +          "${lib.getExe pkgs.dasel} put -f '${configTemplate}' -v '${
> +            builtins.readFile cfg.secretFile
> +          }' -o %S/config.toml 'sessionSecret'";

Also if nix is reading the file doesn't it go into nix store? (Didn't test somebody correct me if not)
