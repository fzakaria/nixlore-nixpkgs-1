From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ups: fix shutting down the UPS from primary monitors
Date: Sun, 17 Dec 2023 03:01:14 +0000
Message-ID: <273397.rc1428996764@nixpkgs.nixlore.dev>
In-Reply-To: <273397.patch.fc004b09e5fb@nixpkgs.nixlore.dev>
References: <273397@nixpkgs.nixlore.dev> <273397.patch.fc004b09e5fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273397#discussion_r1428996764
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nut/default.nix b/pkgs/applications/misc/nut/default.nix
> @@ -63,16 +71,23 @@ stdenv.mkDerivation rec {
> [...]
>        --replace /bin/sleep "${coreutils}/bin/sleep" \
>        --replace /bin/systemctl "${systemd}/bin/systemctl"
>  
>      for file in system/{nut-monitor.service,nut-driver-enumerator.service,nut-server.service,nut-driver@.service} system-shutdown/nutshutdown; do
> -    substituteInPlace $out/lib/systemd/$file \
> -      --replace "$out/etc/nut.conf" "/etc/nut.conf"
> +      substituteInPlace $out/lib/systemd/$file \
> +        --replace "$out/etc/nut.conf" "/etc/nut/nut.conf"

please fix indentation
