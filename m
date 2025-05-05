From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dump1090-fa: init
Date: Mon, 05 May 2025 13:13:59 +0000
Message-ID: <381375.rc2073427127@nixpkgs.nixlore.dev>
In-Reply-To: <381375.rc2072392486@nixpkgs.nixlore.dev>
References: <381375@nixpkgs.nixlore.dev> <381375.rc2072392486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381375#discussion_r2073427127
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/dump1090-fa.md b/nixos/modules/services/misc/dump1090-fa.md
> @@ -0,0 +1,26 @@
> +# Dump1090-fa {#module-services-dump1090-fa}
> +
> +[dump1090-fa](https://github.com/flightaware/dump1090) is a ADS-B, Mode S, and Mode 3A/3C demodulator and decoder that will receive and decode aircraft transponder messages received via a directly connected software defined radio, or from data provided over a network connection.
> +
> +## Configuration {#module-services-dump1090-fa-configuration}
> +
> +When enabled the module will automatically create a systemd service for starting the application making it write json files to `/run/dump1090-fa`.
> +By enabling Nginx (through `services.dump1090-fa.enableNginx`) a `dump1090-fa` virtual host serving both the static web app under `/` and the dynamically generated json files from `/run/dump1090-fa/` under `/data/` is created.

Done, I've hardcoded `/run/dump1090-fa` in the example in the manual as `locations."/data/".alias` since it's the default value, hope it's fine.
