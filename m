From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ups: fix shutting down the UPS from primary monitors
Date: Mon, 11 Dec 2023 23:33:03 +0000
Message-ID: <273397.rc1423237301@nixpkgs.nixlore.dev>
In-Reply-To: <273397.patch.fc004b09e5fb@nixpkgs.nixlore.dev>
References: <273397@nixpkgs.nixlore.dev> <273397.patch.fc004b09e5fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273397#discussion_r1423237301
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nut/default.nix b/pkgs/applications/misc/nut/default.nix
> @@ -63,12 +64,25 @@ stdenv.mkDerivation rec {
> [...]
> +      --replace /bin/sed "${gnused}/bin/sed" \
>        --replace /bin/sleep "${coreutils}/bin/sleep" \
>        --replace /bin/systemctl "${systemd}/bin/systemctl"
>  
>      for file in system/{nut-monitor.service,nut-driver-enumerator.service,nut-server.service,nut-driver@.service} system-shutdown/nutshutdown; do
>      substituteInPlace $out/lib/systemd/$file \
> -      --replace "$out/etc/nut.conf" "/etc/nut.conf"
> +      --replace "$out/etc/nut.conf" "/etc/nut/nut.conf"

nit: indent is off here. due to the `for` it should be one more level.
