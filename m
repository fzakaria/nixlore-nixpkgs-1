From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prometheus-fritz-exporter: init module
Date: Sat, 23 Mar 2024 12:07:29 +0000
Message-ID: <295417.rc1536622769@nixpkgs.nixlore.dev>
In-Reply-To: <295417.rc1536506591@nixpkgs.nixlore.dev>
References: <295417@nixpkgs.nixlore.dev> <295417.rc1536506591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295417#discussion_r1536622769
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

oh i see, thanks.

i got the error "escapeSystemdExecArg only allows strings, paths and numbers" with your suggestion, so i added a toString call for configFile
