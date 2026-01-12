From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openthread-border-router: init at unstable-2024-10-18
Date: Mon, 12 Jan 2026 01:14:43 +0000
Message-ID: <332296.rc2680633934@nixpkgs.nixlore.dev>
In-Reply-To: <332296.patch.0c4c97066d55@nixpkgs.nixlore.dev>
References: <332296@nixpkgs.nixlore.dev> <332296.patch.0c4c97066d55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332296#discussion_r2680633934
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/openthread-border-router.nix b/nixos/modules/services/home-automation/openthread-border-router.nix
> @@ -0,0 +1,266 @@
> [...]
> +
> +  options.services.openthread-border-router = {
> +    enable = lib.mkEnableOption "the OpenThread Border Router";
> +
> +    package = lib.mkPackageOption pkgs "openthread-border-router" { };
> +
> +    backboneInterface = lib.mkOption {
> +      type = lib.types.str;

`--backbone-ifname` [can be specified multiple times](https://github.com/openthread/ot-br-posix/issues/1942#issuecomment-1637942631), so I'd propose changing this to a list.
