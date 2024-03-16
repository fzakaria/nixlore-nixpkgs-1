From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prometheus-fritz-exporter: init module
Date: Sat, 16 Mar 2024 13:18:37 +0000
Message-ID: <295417.rc1527172184@nixpkgs.nixlore.dev>
In-Reply-To: <295417.patch.88daab519596@nixpkgs.nixlore.dev>
References: <295417@nixpkgs.nixlore.dev> <295417.patch.88daab519596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295417#discussion_r1527172184
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/fritz.nix b/nixos/modules/services/monitoring/prometheus/exporters/fritz.nix
> @@ -0,0 +1,102 @@
> [...]
> +      type = types.path;
> +      default = yaml.generate "fritz-exporter.yaml" cfg.settings;
> +      defaultText = "A configuration file generated from the provided nix attributes settings option.";
> +      description = mdDoc ''
> +        A YAML config file which can be used to configure fritz-exporter instead of the nix-generated file.
> +      '';
> +    };
> +    settings = mkOption {

This settings re-export kind of looks strange to me. i understand why you are doing it.
But i think we might could do similar to what the dmarc exporter  https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/monitoring/prometheus/exporters/dmarc.nix#L8 is doing, than re-defining the already existing options, or is there a other module doing the same already? 
For context i am looking for kind of consistency in the way the exporters are being configured and at least on the ones i am using this PR differs in having an additional "settings" inbetween.

edit: forget about that, there are some exporters in nixpkgs that do the same, i just never looked at those until now, and on my click through before writing this i overlicked them. (e.G the processes and scripts exporter are using a settings inbetween).
Tho it feels still kind of inconsistent.
