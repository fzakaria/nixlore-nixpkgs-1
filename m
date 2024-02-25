From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/logiops: init
Date: Sun, 25 Feb 2024 17:44:54 +0000
Message-ID: <287399.rc1501866191@nixpkgs.nixlore.dev>
In-Reply-To: <287399.patch.14d265d20e3d@nixpkgs.nixlore.dev>
References: <287399@nixpkgs.nixlore.dev> <287399.patch.14d265d20e3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287399#discussion_r1501866191
X-GitHub-Login: SuperSandro2000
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

Is there a specific reason why we need this? Usually I thought wantedBy multi-user.target is enough.
