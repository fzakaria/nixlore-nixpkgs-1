From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sharkey wip (dont merge yet)
Date: Tue, 28 May 2024 16:23:21 +0000
Message-ID: <296697.rc1617586167@nixpkgs.nixlore.dev>
In-Reply-To: <296697.patch.86235525c0b4@nixpkgs.nixlore.dev>
References: <296697@nixpkgs.nixlore.dev> <296697.patch.86235525c0b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296697#discussion_r1617586167
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sharkey.nix b/nixos/modules/services/networking/sharkey.nix
> @@ -0,0 +1,70 @@
> [...]
> +        RestrictAddressFamilies = "AF_INET AF_INET6 AF_UNIX AF_NETLINK";
> +        RestrictNamespaces = true;
> +        RestrictRealtime = true;
> +        SystemCallArchitectures = "native";
> +        SystemCallFilter = "@system-service";
> +        UMask = "0077";
> +      };
> +      environment.NODE_ENV = "production";

Why are we setting `NODE_ENV` here *and* in the wrapper?
