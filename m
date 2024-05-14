From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/thermald: improve doc and code about configFile and adaptive
Date: Tue, 14 May 2024 15:25:12 +0000
Message-ID: <309455.rc1600239750@nixpkgs.nixlore.dev>
In-Reply-To: <309455.patch.12e2e82939dc@nixpkgs.nixlore.dev>
References: <309455@nixpkgs.nixlore.dev> <309455.patch.12e2e82939dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309455#discussion_r1600239750
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/thermald.nix b/nixos/modules/services/hardware/thermald.nix
> @@ -50,8 +50,8 @@ in
>              ${optionalString cfg.debug "--loglevel=debug"} \
>              ${optionalString cfg.ignoreCpuidCheck "--ignore-cpuid-check"} \
>              ${optionalString (cfg.configFile != null) "--config-file ${cfg.configFile}"} \
> -            --dbus-enable \
> -            --adaptive
> +            ${optionalString (cfg.configFile == null) "--adaptative"} \

I think using `if` is better since it indicates that only one of `--adaptative` and `--config-file ${cfg.configFile}` will be used:

```nix
${if cfg.configFile != null then "--config-file ${cfg.configFile}" else "--adaptative"}
```

What about also mentioning this in the `description` of `configFile` option?
