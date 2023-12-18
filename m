From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ups: fix shutting down the UPS from primary monitors
Date: Mon, 18 Dec 2023 04:12:31 +0000
Message-ID: <273397.rc1429466137@nixpkgs.nixlore.dev>
In-Reply-To: <273397.rc1428996764@nixpkgs.nixlore.dev>
References: <273397@nixpkgs.nixlore.dev> <273397.rc1428996764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273397#discussion_r1429466137
X-GitHub-Login: philiptaron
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

Sorry @pbsds, [I asked him to do this](https://github.com/NixOS/nixpkgs/pull/273397#discussion_r1423237301) since I noted that it wasn't indented yet was in a `for` loop.
