From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pr-tracker: init module
Date: Thu, 10 Oct 2024 17:40:14 +0000
Message-ID: <334482.rc1795855846@nixpkgs.nixlore.dev>
In-Reply-To: <334482.rc1795815312@nixpkgs.nixlore.dev>
References: <334482@nixpkgs.nixlore.dev> <334482.rc1795815312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334482#discussion_r1795855846
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pr-tracker.nix b/nixos/modules/services/web-apps/pr-tracker.nix
> @@ -0,0 +1,315 @@
> [...]
> +          How often to fetch nixpkgs if `cfg.nixpkgsClone.managedByModule` is true.
> +        '';
> +      };
> +    };
> +
> +    userAgent = mkOption {
> +      type = types.str;
> +      example = "my pr-tracker";

There's no default on purpose, because [GitHub wants the User-Agent to tell them how to contact you](https://docs.github.com/en/rest/using-the-rest-api/getting-started-with-the-rest-api?apiVersion=2022-11-28#user-agent) (the person running the service).
