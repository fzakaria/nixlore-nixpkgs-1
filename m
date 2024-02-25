From: "kylechui" <kylechui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/logiops: init
Date: Sun, 25 Feb 2024 18:51:08 +0000
Message-ID: <287399.rc1501876425@nixpkgs.nixlore.dev>
In-Reply-To: <287399.rc1501866191@nixpkgs.nixlore.dev>
References: <287399@nixpkgs.nixlore.dev> <287399.rc1501866191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287399#discussion_r1501876425
X-GitHub-Login: kylechui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/logiops.nix b/nixos/modules/services/hardware/logiops.nix
> @@ -0,0 +1,147 @@
> [...]
> +      description = "Logitech Configuration Daemon";
> +      documentation = [ "https://github.com/PixlOne/logiops" ];
> +
> +      wantedBy = [ "multi-user.target" ];
> +
> +      startLimitIntervalSec = 0;
> +      after = [ "multi-user.target" ];
> +      wants = [ "multi-user.target" ];

It is used in the original package, see [this file](https://github.com/PixlOne/logiops/blob/94f6dbab5390c1c7375836dd9314c0c2488e48a3/src/logid/logid.service.in#L4)
