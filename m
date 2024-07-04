From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.19
Date: Thu, 04 Jul 2024 13:18:55 +0000
Message-ID: <316975.rc1665703855@nixpkgs.nixlore.dev>
In-Reply-To: <316975.patch.6e9e75f7f221@nixpkgs.nixlore.dev>
References: <316975@nixpkgs.nixlore.dev> <316975.patch.6e9e75f7f221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316975#discussion_r1665703855
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/wivrn.nix b/nixos/modules/services/video/wivrn.nix
> @@ -0,0 +1,170 @@
> [...]
> +  applicationPath = mkIf applicationCheck applicationBinary;
> +
> +  applicationConcat = (
> +    if builtins.isList cfg.config.json.application
> +    then builtins.concatStringsSep " " ([ (getExe applicationBinary) ] ++ applicationStrings)
> +    else (getExe applicationBinary)
> +  );
> +  applicationUpdate = cfg.config.json // optionalAttrs applicationCheck { application = applicationConcat; };

```suggestion
  applicationUpdate = lib.recursiveUpdate cfg.config.json (optionalAttrs applicationCheck { application = applicationConcat; });
```
