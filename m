From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/conduwuit: init
Date: Thu, 05 Dec 2024 16:17:24 +0000
Message-ID: <353651.rc1871682595@nixpkgs.nixlore.dev>
In-Reply-To: <353651.rc1871648400@nixpkgs.nixlore.dev>
References: <353651@nixpkgs.nixlore.dev> <353651.rc1871648400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353651#discussion_r1871682595
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/conduwuit.nix b/nixos/modules/services/matrix/conduwuit.nix
> @@ -0,0 +1,299 @@
> [...]
> +        RuntimeDirectory = "conduwuit";
> +        RuntimeDirectoryMode = "0750";
> +
> +        ExecStart = lib.getExe cfg.package;
> +        Restart = "on-failure";
> +        RestartSec = 10;
> +        TimeoutStopSec = "4m";
> +        TimeoutStartSec = "4m";

The linked systemd unit also has no explanation why the default should be changed. In question this might just delay a shutdown/restart/rebuild unnecessarily in case of an error.
