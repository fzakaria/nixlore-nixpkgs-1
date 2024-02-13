From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Tue, 13 Feb 2024 12:02:08 +0000
Message-ID: <287236.rc1487729706@nixpkgs.nixlore.dev>
In-Reply-To: <287236.patch.57cad5cb7274@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev> <287236.patch.57cad5cb7274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#discussion_r1487729706
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
> @@ -1,171 +1,320 @@
> [...]
> +                default = true;
> +                description = "start service with the system";
> +              };
> +
> +              hardened = mkOption {
> +                type = bool;
> +                default = true;
> +                description = "harden the service by running as ephemeral user with minimal set of permissions";

```suggestion
                description = "Hardens the service by running as a [dynamic user](https://0pointer.net/blog/dynamic-users-with-systemd.html)";
```
