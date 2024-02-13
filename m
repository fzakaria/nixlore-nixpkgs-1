From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Tue, 13 Feb 2024 14:26:05 +0000
Message-ID: <287236.rc1487955113@nixpkgs.nixlore.dev>
In-Reply-To: <287236.patch.5e9af4a3d09a@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev> <287236.patch.5e9af4a3d09a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#discussion_r1487955113
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird.md b/nixos/modules/services/networking/netbird.md
> @@ -2,55 +2,113 @@
> [...]
> +Above configuration will:
> +
> +1. start the Netbird daemon in `netbird-wt1.service`
> +2. manage `netbird-wt1` network/wireguard interface
> +3. listen for incoming remote connections on the port `51830`
> +4. use the `/var/lib/netbird-wt1/config.json` configuration file
> +5. will be locally manageable on `unix:///var/run/netbird-wt1/sock` socket
> +6. will have a `netbird-wt1` shortcut as alternative to `netbird --daemon-addr unix:///var/run/netbird-wt1/sock`

```suggestion
The daemon started via this configuration will:

1. run as the `netbird-wt1.service`
2. manage the `netbird-wt1` network interface
3. listen for incoming remote connections on the port `51830`
4. use the `/var/lib/netbird-wt1/config.json` configuration file
5. be locally manageable through the `unix:///var/run/netbird-wt1/sock` socket

A `netbird-wt1` shortcut will be made available to interact with the daemon using the correct settings.
```
