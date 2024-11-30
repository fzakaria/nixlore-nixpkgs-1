From: "av-gal" <av-gal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autobrr: init at 1.57.0
Date: Sat, 30 Nov 2024 07:22:58 +0000
Message-ID: <287593.rc1864145873@nixpkgs.nixlore.dev>
In-Reply-To: <287593.rc1863186193@nixpkgs.nixlore.dev>
References: <287593@nixpkgs.nixlore.dev> <287593.rc1863186193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287593#discussion_r1864145873
X-GitHub-Login: av-gal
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

I also cannot find any documentation for autobrr's environment variables outside of the code, so I don't want to point users towards them.
