From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-nut-exporter: use extraFlags, add nutVariables option
Date: Mon, 12 Aug 2024 19:28:59 +0000
Message-ID: <289863.rc1714272281@nixpkgs.nixlore.dev>
In-Reply-To: <289863.patch.bbad81f93796@nixpkgs.nixlore.dev>
References: <289863@nixpkgs.nixlore.dev> <289863.patch.bbad81f93796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289863#discussion_r1714272281
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/nut.nix b/nixos/modules/services/monitoring/prometheus/exporters/nut.nix
> @@ -36,6 +36,17 @@ in
> [...]
>      };
> +    nutVariables = mkOption {
> +      type = types.listOf types.str;
> +      default = [ ];
> +      description = ''
> +        List of NUT variable names to monitor.
> +
> +        If no variables are set, all numeric variables will be exported automatically.

Hi, I set up nut_exporter recently and learned I needed `nutVariables = [ "" ]` (list with empty string) to trigger upstream behaviour of exporting all metrics. (Before I did that my grafana dashboard had missing data.)

The wording of the option description here sounds like this behaviour is default (export all variables), but it seems not to be the case.

Should we change the default to export all? Or update the docstring? Or contact upstream about why exporting everything isn't enabled by default?
