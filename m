From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prometheus-fritz-exporter: init module
Date: Sat, 23 Mar 2024 01:34:56 +0000
Message-ID: <295417.rc1536506591@nixpkgs.nixlore.dev>
In-Reply-To: <295417.patch.88daab519596@nixpkgs.nixlore.dev>
References: <295417@nixpkgs.nixlore.dev> <295417.patch.88daab519596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295417#discussion_r1536506591
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/fritz.nix b/nixos/modules/services/monitoring/prometheus/exporters/fritz.nix
> @@ -0,0 +1,98 @@
> [...]
> +
> +  serviceOpts = {
> +    serviceConfig = {
> +      ExecStart = ''
> +        ${lib.getExe pkgs.fritz-exporter} \
> +          --config ${configFile} \
> +          ${concatStringsSep " \\\n  " cfg.extraFlags}
> +      '';

```suggestion
      ExecStart = utils.escapeSystemdExecArgs ([
        (lib.getExe pkgs.fritz-exporter)
        "--config" configFile
      ] ++ cfg.extraFlags);
```
