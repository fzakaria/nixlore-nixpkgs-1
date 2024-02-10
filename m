From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/logiops: init
Date: Sat, 10 Feb 2024 13:57:23 +0000
Message-ID: <287399.rc1485121262@nixpkgs.nixlore.dev>
In-Reply-To: <287399.patch.14d265d20e3d@nixpkgs.nixlore.dev>
References: <287399@nixpkgs.nixlore.dev> <287399.patch.14d265d20e3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287399#discussion_r1485121262
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/logiops.nix b/nixos/modules/services/hardware/logiops.nix
> @@ -0,0 +1,164 @@
> [...]
> +        MemoryDenyWriteExecute = true;
> +        RestrictRealtime = true;
> +        LockPersonality = true;
> +        ProtectProc = "invisible";
> +        SystemCallFilter = [ "nice" "@system-service" "~@privileged" ];
> +        RestrictAddressFamilies = [ "AF_NETLINK" ];
> +        RestrictSUIDSGID = true;
> +        IPAddressDeny = [ "any" ];

I believe this effect is already achieved by `PrivateNetwork`. AFAIK, it will put the service into it's own network namespace, without any other interfaces than loopback.
