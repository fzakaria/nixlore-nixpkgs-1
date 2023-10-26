From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Rebuildable system & appliance
Date: Thu, 26 Oct 2023 09:19:22 +0000
Message-ID: <263462.rc1372853693@nixpkgs.nixlore.dev>
In-Reply-To: <263462.r1699120900@nixpkgs.nixlore.dev>
References: <263462@nixpkgs.nixlore.dev> <263462.r1699120900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263462#discussion_r1372853693
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/appliance.nix b/nixos/modules/profiles/appliance.nix
> @@ -0,0 +1,25 @@
> [...]
> +  # Appliances are always "minimal".
> +  imports = [
> +    "${modulesPath}/profiles/minimal.nix"
> +  ];
> +
> +  # The system cannot be rebuilt.
> +  nix.enable = false;
> +  system.rebuildable = false;

This should be factored out into `virtual-appliance.nix` which can then import this file.
Hardware appliances need an upgrade mechanism, and that would probably involve `switch`-ing.
