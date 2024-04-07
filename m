From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefly-iii: init at 6.1.13, nixos/firefly-iii: init
Date: Sun, 07 Apr 2024 07:11:37 +0000
Message-ID: <302136.rc1554832807@nixpkgs.nixlore.dev>
In-Reply-To: <302136.rc1554828861@nixpkgs.nixlore.dev>
References: <302136@nixpkgs.nixlore.dev> <302136.rc1554828861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302136#discussion_r1554832807
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/firefly-iii.nix b/nixos/modules/services/web-apps/firefly-iii.nix
> @@ -0,0 +1,355 @@
> [...]
> +    User = user;
> +    Group = group;
> +    StateDirectory = "firefly-iii";
> +    WorkingDirectory = "${cfg.package}";
> +    PrivateTmp = true;
> +    PrivateDevices = true;
> +    CapabilityBoundingSet = "";
> +    AmbientCapabilities = "";

It explicitly disallows any capabilities. If these aren't specified then no capabilities are restricted.
