From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Initial Prometheus DNSSEC Exporter package, module and test
Date: Tue, 26 Mar 2024 16:05:09 +0000
Message-ID: <299230.rc1539563281@nixpkgs.nixlore.dev>
In-Reply-To: <299230.patch.d6ea20b53ea0@nixpkgs.nixlore.dev>
References: <299230@nixpkgs.nixlore.dev> <299230.patch.d6ea20b53ea0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299230#discussion_r1539563281
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/dnssec.nix b/nixos/modules/services/monitoring/prometheus/exporters/dnssec.nix
> @@ -0,0 +1,98 @@
> [...]
> +    ]
> +      ++ optionals (cfg.timeout != null) [
> +      "-timeout ${escapeShellArg cfg.timeout}"
> +    ]
> +      ++ cfg.extraFlags)}";
> +      in
> +      {
> +        ExecStart = "${startScript}/bin/prometheus-dnssec-exporter-start";

```suggestion
        ExecStart = lib.getExe startScript;
```
