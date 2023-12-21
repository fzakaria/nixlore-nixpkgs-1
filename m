From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mympd: init
Date: Thu, 21 Dec 2023 12:47:48 +0000
Message-ID: <275281.rc1434031300@nixpkgs.nixlore.dev>
In-Reply-To: <275281.patch.3c4ddf82842a@nixpkgs.nixlore.dev>
References: <275281@nixpkgs.nixlore.dev> <275281.patch.3c4ddf82842a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275281#discussion_r1434031300
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mympd.nix b/nixos/modules/services/audio/mympd.nix
> @@ -0,0 +1,127 @@
> [...]
> +        RestrictRealtime = true;
> +        StateDirectory = "mympd";
> +        CacheDirectory = "mympd";
> +        RestrictAddressFamilies = "AF_INET AF_INET6 AF_NETLINK AF_UNIX";
> +        RestrictNamespaces = true;
> +        SystemCallArchitectures = "native";
> +        SystemCallFilter = "@system-service";
> +        SupplementaryGroups = cfg.extraGroups;

LOL That's a bit insane but I won't resist!
