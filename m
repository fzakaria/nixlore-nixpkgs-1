From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/logiops: init
Date: Sun, 11 Feb 2024 00:41:36 +0000
Message-ID: <287399.rc1485390710@nixpkgs.nixlore.dev>
In-Reply-To: <287399.rc1485113921@nixpkgs.nixlore.dev>
References: <287399@nixpkgs.nixlore.dev> <287399.rc1485113921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287399#discussion_r1485390710
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/logiops.nix b/nixos/modules/services/hardware/logiops.nix
> @@ -0,0 +1,164 @@
> [...]
> +      '';
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    environment.etc."logid.cfg".text = ''
> +      ${cfg.extraConfig}
> +    '';

No, it's already implemented at `pkgs/pkgs-lib/formats/libconfig`. The diff I provided above *should* work, but there might be other issues to clear up.
