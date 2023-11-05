From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/exportarr: init
Date: Sun, 05 Nov 2023 21:55:53 +0000
Message-ID: <265696.rc1382656925@nixpkgs.nixlore.dev>
In-Reply-To: <265696.patch.4d1680ccc7a3@nixpkgs.nixlore.dev>
References: <265696@nixpkgs.nixlore.dev> <265696.patch.4d1680ccc7a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265696#discussion_r1382656925
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/exportarr.nix b/nixos/modules/services/monitoring/prometheus/exporters/exportarr.nix
> @@ -0,0 +1,52 @@
> [...]
> +      };
> +    };
> +  };
> +  serviceOpts = {
> +    serviceConfig = {
> +      LoadCredential = lib.optionalString (cfg.apiKeyFile != null) "api-key:${cfg.apiKeyFile}";
> +      ExecStart = ''${cfg.package}/bin/exportarr ${type} "$@"'';
> +    };

Just a bit more hardening. I've tested these parameters and they don't seem to break anything.

```suggestion
    serviceConfig = {
      LoadCredential = lib.optionalString (cfg.apiKeyFile != null) "api-key:${cfg.apiKeyFile}";
      ExecStart = ''${cfg.package}/bin/exportarr ${type} "$@"'';
      ProcSubset = "pid";
      ProtectProc = "invisible";
      SystemCallFilter = ["@system-service" "~@privileged"];
    };
```
