From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/coturn: set up sandboxing
Date: Mon, 14 Oct 2024 15:53:38 +0000
Message-ID: <348396.rc1799754397@nixpkgs.nixlore.dev>
In-Reply-To: <348396.patch.72dd22a02df8@nixpkgs.nixlore.dev>
References: <348396@nixpkgs.nixlore.dev> <348396.patch.72dd22a02df8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348396#discussion_r1799754397
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/coturn.nix b/nixos/modules/services/networking/coturn.nix
> @@ -341,25 +341,66 @@ in {
> [...]
> +            "AF_NETLINK"
> +            "AF_UNSPEC"
> +          ];
> +          RestrictNamespaces = true;
> +          RestrictRealtime = true;
> +          RestrictSUIDSGID = true;
> +          SystemCallArchitectures = "native";
> +          SystemCallFilter = [

`systemd-analyze` also (used to?) flag `@mount` and `@resources`, I think those can be excluded as well here.
