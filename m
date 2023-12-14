From: "ipetkov" <ipetkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ups: fix shutting down the UPS from primary monitors
Date: Thu, 14 Dec 2023 00:03:15 +0000
Message-ID: <273397.rc1426007185@nixpkgs.nixlore.dev>
In-Reply-To: <273397.rc1423241896@nixpkgs.nixlore.dev>
References: <273397@nixpkgs.nixlore.dev> <273397.rc1423241896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273397#discussion_r1426007185
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nut/default.nix b/pkgs/applications/misc/nut/default.nix
> @@ -63,12 +64,25 @@ stdenv.mkDerivation rec {
> [...]
> +    substituteInPlace $out/lib/systemd/system/nut-driver-enumerator.path \
> +      --replace "$out/etc/ups.conf" "/etc/nut/ups.conf"
> +
> +    # Inject a default value for NUT_CONFPATH into all binaries since the way we build the package
> +    # results in the binaries being hardcoded to check $out/etc/ups.conf instead of
> +    # /etc/nut/ups.conf (where the module places the file). We also cannot use
> +    # `--sysconfdir=/etc/nut` since that results in the install phase trying to install directly
> +    # into /etc/nut which predictably fails

Decided to go with 1. above to keep things simple, but happy to revisit if anyone disagrees!
