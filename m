From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ctrld: init at 1.3.3
Date: Fri, 19 Jan 2024 03:04:07 +0000
Message-ID: <275730.rc1458231971@nixpkgs.nixlore.dev>
In-Reply-To: <275730.patch.662352127b7d@nixpkgs.nixlore.dev>
References: <275730@nixpkgs.nixlore.dev> <275730.patch.662352127b7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275730#discussion_r1458231971
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ctrld.nix b/nixos/modules/services/networking/ctrld.nix
> @@ -0,0 +1,86 @@
> [...]
> +        Configuration for ctrld, see
> +        <https://github.com/Control-D-Inc/ctrld/blob/release-branch-v${pkgs.ctrld.version}/docs/config.md>
> +      '';
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    networking.nameservers = mkDefault [ "127.0.0.1" ];

I'm not too sure we should be as careful as to use `mkDefault` here. I imagine a setting where the user enables this service, forgetting that they set their name server to `8.8.8.8` or whatever, and now everything doesn't work for some reason.
