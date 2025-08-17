From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/urlwatch: init module
Date: Sun, 17 Aug 2025 10:19:19 +0000
Message-ID: <423275.rc2280818934@nixpkgs.nixlore.dev>
In-Reply-To: <423275.patch.99ab16481b23@nixpkgs.nixlore.dev>
References: <423275@nixpkgs.nixlore.dev> <423275.patch.99ab16481b23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423275#discussion_r2280818934
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/urlwatch.nix b/nixos/modules/services/monitoring/urlwatch.nix
> @@ -0,0 +1,89 @@
> [...]
> +  format = pkgs.formats.yaml { };
> +  configurationFile = format.generate "urlwatch.yaml" cfg.configuration;
> +  urlsFile = lib.pipe cfg.jobs [
> +    (map (format.generate "jobfile"))
> +    (map builtins.readFile)
> +    (builtins.concatStringsSep "---\n")
> +    (pkgs.writeText "urls.yaml")
> +  ];

```suggestion
  urlsFile = lib.concatMapStringsSep "---\n" (x: ) ....
```
i think [concatMapStringsSep](https://noogle.dev/f/lib/concatMapStringsSep) is more what you're looking for ;p
