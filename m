From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] auto-epp: init at 1.2.1
Date: Thu, 19 Oct 2023 16:32:06 +0000
Message-ID: <261378.rc1365829060@nixpkgs.nixlore.dev>
In-Reply-To: <261378.rc1361025642@nixpkgs.nixlore.dev>
References: <261378@nixpkgs.nixlore.dev> <261378.rc1361025642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261378#discussion_r1365829060
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/auto-epp.nix b/nixos/modules/services/hardware/auto-epp.nix
> @@ -0,0 +1,59 @@
> [...]
> +     epp_state_for_BAT=${cfg.batState}
> +    '';
> +
> +    systemd.packages = [ package ];
> +
> +    systemd.services.auto-epp = {
> +      enable = true;
> +      after = [ "network.target" "network-online.target"  ];

Cool. Maybe we should notify upstream
