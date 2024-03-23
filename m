From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prometheus-fritz-exporter: init module
Date: Sat, 23 Mar 2024 14:25:07 +0000
Message-ID: <295417.rc1536641369@nixpkgs.nixlore.dev>
In-Reply-To: <295417.rc1536506591@nixpkgs.nixlore.dev>
References: <295417@nixpkgs.nixlore.dev> <295417.rc1536506591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295417#discussion_r1536641369
X-GitHub-Login: NyCodeGHG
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

i'm using Args, not Arg.

with this code, it fails with the error message "escapeSystemdExecArg only allows strings, paths and numbers"
```nix
utils.escapeSystemdExecArgs ([
        (lib.getExe pkgs.fritz-exporter)
        "--config" configFile
      ] ++ cfg.extraFlags)
```
