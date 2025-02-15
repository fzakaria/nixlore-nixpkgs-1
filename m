From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ntpd-rs: harden systemd service
Date: Sat, 15 Feb 2025 18:12:43 +0000
Message-ID: <372009.rc1957168506@nixpkgs.nixlore.dev>
In-Reply-To: <372009.rc1957166650@nixpkgs.nixlore.dev>
References: <372009@nixpkgs.nixlore.dev> <372009.rc1957166650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372009#discussion_r1957168506
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ntp/ntpd-rs.nix b/nixos/modules/services/networking/ntp/ntpd-rs.nix
> @@ -74,11 +74,64 @@ in
> [...]
> +          "CAP_NET_BIND_SERVICE" # required to bind port 123
> +          "CAP_SYS_TIME" # required to set system clock
> +        ];
> +        AmbientCapabilities = [ "CAP_SYS_TIME" ];
> +        RestrictAddressFamilies = [
> +          "AF_INET"
> +          "AF_INET6"
> +          "AF_NETLINK"

Without `AF_NETLINK` the service fails to start.

```
systemd[1]: Started Network Time Service (ntpd-rs).
systemd[1]: ntpd-rs.service: Main process exited, code=exited, status=1/FAILURE
systemd[1]: ntpd-rs.service: Failed with result 'exit-code'.
```
