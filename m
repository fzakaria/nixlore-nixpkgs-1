From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] config.services.fwknopd: new service
Date: Sat, 20 Jan 2024 02:55:18 +0000
Message-ID: <281877.rc1460159811@nixpkgs.nixlore.dev>
In-Reply-To: <281877.rc1458352596@nixpkgs.nixlore.dev>
References: <281877@nixpkgs.nixlore.dev> <281877.rc1458352596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281877#discussion_r1460159811
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fwknopd.nix b/nixos/modules/services/security/fwknopd.nix
> @@ -0,0 +1,287 @@
> [...]
> +        User = "fwknopd";
> +        Group = "fwknopd";
> +        UMask = 0077;
> +        StateDirectory = "fwknopd";
> +        StateDirectoryMode = "700";
> +        AmbientCapabilities = "CAP_NET_RAW CAP_NET_ADMIN";
> +        Restart = "on-failure";
> +        ExecStart = pkgs.writeShellScript "fwknopd-start.sh"

Pretty much, it doesn't seem like there's anything happening here that would warrant the need for a shell in the ExecStart line.
