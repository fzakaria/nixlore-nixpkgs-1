From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Fri, 01 Nov 2024 12:27:40 +0000
Message-ID: <332699.rc1825764959@nixpkgs.nixlore.dev>
In-Reply-To: <332699.rc1825236623@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev> <332699.rc1825236623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1825764959
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/taler/module.nix b/nixos/modules/services/taler/module.nix
> @@ -0,0 +1,108 @@
> [...]
> +              default = "\${CACHE_DIRECTORY}/";
> +            };
> +            TALER_RUNTIME_DIR = lib.mkOption {
> +              type = lib.types.str;
> +              internal = true;
> +              default = cfg.runtimeDir;
> +            };
> +          };

I'm a bit wary of setting things so that the upstream users cannot modify them whatsoever. People tend to have weird usecases for things that I hadn't thought about before. Like for example, someone might want to store the `DATA_HOME` on a different drive and for some reason can't resort to bindmounts, or want to store their cache in an in-memory disk.

If you remove the `lib.mkDefault`, people would have to use `mkForce` as if to say "I know what I'm doing". How does that sound?
