From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-redis-exporter: allow `AF_UNIX`
Date: Tue, 16 Apr 2024 04:28:57 +0000
Message-ID: <304205.rc1566691261@nixpkgs.nixlore.dev>
In-Reply-To: <304205.patch.1dcf30f141f6@nixpkgs.nixlore.dev>
References: <304205@nixpkgs.nixlore.dev> <304205.patch.1dcf30f141f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304205#discussion_r1566691261
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/redis.nix b/nixos/modules/services/monitoring/prometheus/exporters/redis.nix
> @@ -9,6 +9,7 @@ in
>    port = 9121;
>    serviceOpts = {
>      serviceConfig = {
> +      RestrictAddressFamilies = [ "AF_INET" "AF_INET6" "AF_UNIX" ];

This will render to
`[ "AF_INET" "AF_INET6" "AF_UNIX" "AF_INET" "AF_INET6" ]` due to merging with the default set from all exporters. You should just add `"AF_UNIX"`
