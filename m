From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/homepage-dashboard: harden service
Date: Sun, 02 Feb 2025 02:22:16 +0000
Message-ID: <377886.rc1938383763@nixpkgs.nixlore.dev>
In-Reply-To: <377886.patch.d3883071305e@nixpkgs.nixlore.dev>
References: <377886@nixpkgs.nixlore.dev> <377886.patch.d3883071305e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377886#discussion_r1938383763
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/homepage-dashboard.nix b/nixos/modules/services/misc/homepage-dashboard.nix
> @@ -247,12 +247,49 @@ in
> [...]
> +          SystemCallArchitectures = "native";
> +          SystemCallFilter = [
> +            "@system-service"
> +            "~@resources"
> +          ];
> +          ProtectProc = "invisible";
> +          ProtectHostname = true;
> +          ProcSubset = "pid";

Setting this to `pid` breaks `services.homepage-dashboard.widgets = [{ resources.cpu = true; }];`, always showing 0% usage.
