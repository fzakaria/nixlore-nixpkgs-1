From: "kylechui" <kylechui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/logiops: init
Date: Sat, 10 Feb 2024 22:38:13 +0000
Message-ID: <287399.rc1485338729@nixpkgs.nixlore.dev>
In-Reply-To: <287399.rc1485121262@nixpkgs.nixlore.dev>
References: <287399@nixpkgs.nixlore.dev> <287399.rc1485121262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287399#discussion_r1485338729
X-GitHub-Login: kylechui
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

Is this a reference to just the `IPAddressDeny` line? I agree for that one, but from what I can tell from the `systemd` docs  seems like `PrivateNetwork` doesn't overlap with the other hardening settings (i.e. `SystemCallFilter`, `RestrictAddressFamilies`, `RestrictSUIDSGID`).
