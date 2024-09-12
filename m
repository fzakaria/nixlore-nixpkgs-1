From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Thu, 12 Sep 2024 15:11:44 +0000
Message-ID: <332699.rc1757080750@nixpkgs.nixlore.dev>
In-Reply-To: <332699.r2300658126@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev> <332699.r2300658126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1757080750
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/libeufin/bank.nix b/nixos/modules/services/libeufin/bank.nix
> @@ -0,0 +1,121 @@
> [...]
> +    systemd.services = {
> +      ${bankServiceName} = {
> +        serviceConfig = {
> +          DynamicUser = true;
> +          User = bankServiceName;
> +          ExecStart =
> +            "${lib.getExe this.package} serve -c ${configFile}" + lib.optionalString this.debug " -L debug";
> +        };

IMO this looks a bit nicer:

```suggestion
          ExecStart = toString [
            (lib.getExe this.package)
            "serve -c ${configFile}"
            (lib.optionalString this.debug "-L debug")
          ];
        };
```
