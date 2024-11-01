From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Fri, 01 Nov 2024 12:56:43 +0000
Message-ID: <332699.rc1825789196@nixpkgs.nixlore.dev>
In-Reply-To: <332699.rc1825236882@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev> <332699.rc1825236882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1825789196
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/taler/module.nix b/nixos/modules/services/taler/module.nix
> @@ -0,0 +1,108 @@
> [...]
> +              internal = true;
> +              default = cfg.runtimeDir;
> +            };
> +          };
> +          taler = {
> +            CURRENCY = lib.mkOption {
> +              type = lib.types.str;
> +              defaultText = "None, you must set this yourself.";

Yes, and I'm suggesting we do not do that. There are probably thousands of options around nixpkgs at this point that have this requirement, and it's better if we use the module system, option `example`s, and `meta.doc`s to tell users what they need to set to have a working service. The module system could definitely throw a better error message when something required is left unset, but I do not think that using `defaultText` for this unintended purpose is a good solution.
