From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vaultwarden: add more systemd service hardening; move state dir in 24.05
Date: Fri, 05 Apr 2024 21:32:11 +0000
Message-ID: <292485.rc1554325549@nixpkgs.nixlore.dev>
In-Reply-To: <292485.patch.d7adf9072663@nixpkgs.nixlore.dev>
References: <292485@nixpkgs.nixlore.dev> <292485.patch.d7adf9072663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292485#discussion_r1554325549
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
> @@ -191,8 +197,36 @@ in {
> [...]
> +        ProcSubset = "pid";
> +        PrivateUsers = true;
> +        ProtectHostname = true;
> +        ProtectKernelTunables = true;
> +        RestrictAddressFamilies = [
> +          "AF_INET"
> +          "AF_INET6"
> +          "AF_NETLINK"

```suggestion
          "AF_NETLINK"
          "AF_UNIX"
```
otherwise connecting to postgres via unix socket fails with:

```
"connection to server on socket \"/run/postgresql/.s.PGSQL.5432\" failed: could not create socket: Address family not supported by protocol\n",
```
