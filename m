From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] scrutiny: init at 0.7.2 (+nix module, tests)
Date: Tue, 20 Feb 2024 09:21:48 +0000
Message-ID: <289934.rc1495489534@nixpkgs.nixlore.dev>
In-Reply-To: <289934.rc1495469084@nixpkgs.nixlore.dev>
References: <289934@nixpkgs.nixlore.dev> <289934.rc1495469084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289934#discussion_r1495489534
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/scrutiny.nix b/nixos/modules/services/monitoring/scrutiny.nix
> @@ -0,0 +1,216 @@
> [...]
> +
> +        scrutiny-collector = lib.mkIf cfg.collector.enable {
> +          description = "Scrutiny Collector Service";
> +          environment = {
> +            COLLECTOR_API_ENDPOINT = "${cfg.collector.endpoint}";
> +          };
> +          serviceConfig = {
> +            Type = "oneshot";

No, this is not long running. It's a one-shot that uses a systemd timer to spawn on an interval. The upstream uses cron for the same purpose.
