From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/recyclarr: init module
Date: Thu, 30 Jan 2025 22:42:33 +0000
Message-ID: <374070.rc1936389131@nixpkgs.nixlore.dev>
In-Reply-To: <374070.patch.77163c220560@nixpkgs.nixlore.dev>
References: <374070@nixpkgs.nixlore.dev> <374070.patch.77163c220560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374070#discussion_r1936389131
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/recyclarr.nix b/nixos/modules/services/misc/recyclarr.nix
> @@ -0,0 +1,166 @@
> [...]
> +        group = cfg.group;
> +      };
> +    };
> +
> +    systemd.services.recyclarr = {
> +      description = "Recyclarr Service";
> +
> +      preStart = utils.genJqSecretsReplacementSnippet cfg.configuration configPath;

An explicit note about using JSON instead of YAML makes it easier to know it isn't a mistake when reading it later.

```suggestion
      # YAML is a JSON super-set
      preStart = utils.genJqSecretsReplacementSnippet cfg.configuration configPath;
```
