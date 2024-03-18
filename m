From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prometheus-fritz-exporter: init module
Date: Mon, 18 Mar 2024 14:15:33 +0000
Message-ID: <295417.rc1528650932@nixpkgs.nixlore.dev>
In-Reply-To: <295417.rc1527624784@nixpkgs.nixlore.dev>
References: <295417@nixpkgs.nixlore.dev> <295417.rc1527624784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295417#discussion_r1528650932
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/fritz.nix b/nixos/modules/services/monitoring/prometheus/exporters/fritz.nix
> @@ -0,0 +1,98 @@
> [...]
> +          devices = mkOption {
> +            default = [];
> +            description = "Fritz!-devices to monitor using the exporter.";
> +            type = with types; listOf (submodule {
> +              freeformType = yaml.type;
> +
> +              options = {
> +                name = mkOption {

Oh, thats a problem, I'm not sure what would be the best way to fix this
