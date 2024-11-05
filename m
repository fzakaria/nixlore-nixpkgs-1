From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/seaweedfs: init
Date: Tue, 05 Nov 2024 20:12:31 +0000
Message-ID: <353890.rc1829944993@nixpkgs.nixlore.dev>
In-Reply-To: <353890.patch.e8492bacc2a0@nixpkgs.nixlore.dev>
References: <353890@nixpkgs.nixlore.dev> <353890.patch.e8492bacc2a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353890#discussion_r1829944993
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/seaweedfs.nix b/nixos/modules/services/network-filesystems/seaweedfs.nix
> @@ -0,0 +1,257 @@
> [...]
> +      ip = mkOption {
> +        type = types.str;
> +        description = "IP address to bind to.";
> +      };
> +
> +      dataDir = mkOption {
> +        type = types.str;
> +        default = "/var/lib/seaweedfs/master";

I would recommend refactoring `/var/lib/seaweedfs` into a variable (as it's used multiple times).
