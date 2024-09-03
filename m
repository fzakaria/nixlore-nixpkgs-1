From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: support dm-verity
Date: Tue, 03 Sep 2024 15:54:21 +0000
Message-ID: <336983.rc1742310032@nixpkgs.nixlore.dev>
In-Reply-To: <336983.patch.d0213a75e0ac@nixpkgs.nixlore.dev>
References: <336983@nixpkgs.nixlore.dev> <336983.patch.d0213a75e0ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336983#discussion_r1742310032
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/dm-verity.nix b/nixos/tests/dm-verity.nix
> @@ -0,0 +1,239 @@
> [...]
> +      system.image.version = imageVersion;
> +
> +      fileSystems = lib.mkForce { };
> +      virtualisation.fileSystems = lib.mkForce { };
> +
> +      # Provides 'veritysetup' to check if the verity-protected device
> +      # has been mapped correctly.
> +      environment.systemPackages = with pkgs; [ cryptsetup ];

I thought you got this from `nixos/modules/profiles/base.nix`, but I guess I don't understand when that base profile is included or not.
