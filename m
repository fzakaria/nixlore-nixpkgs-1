From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Rebuildable system & appliance
Date: Sun, 05 Nov 2023 00:03:37 +0000
Message-ID: <263462.rc1382483933@nixpkgs.nixlore.dev>
In-Reply-To: <263462.patch.8dfe8e447efe@nixpkgs.nixlore.dev>
References: <263462@nixpkgs.nixlore.dev> <263462.patch.8dfe8e447efe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263462#discussion_r1382483933
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/minimal.nix b/nixos/modules/profiles/minimal.nix
> @@ -18,6 +18,15 @@ with lib;
> [...]
> +  environment.defaultPackages = mkDefault [ ];
> +
> +  # The lessopen package pulls in Perl.
> +  programs.less.lessopen = mkDefault null;
> +
> +  # This pulls in nixos-containers which depends on Perl.
> +  boot.enableContainers = mkDefault false;
> +

Can we please add a release note entry for `boot.enableContainers`?

https://discourse.nixos.org/t/breaking-changes-announcement-for-unstable/17574 would have been fitting as well.
