From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] xppen: init package with nixos module
Date: Fri, 02 Feb 2024 01:42:23 +0000
Message-ID: <285660.rc1475413978@nixpkgs.nixlore.dev>
In-Reply-To: <285660.rc1475364096@nixpkgs.nixlore.dev>
References: <285660@nixpkgs.nixlore.dev> <285660.rc1475364096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285660#discussion_r1475413978
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/xppen.nix b/nixos/modules/programs/xppen.nix
> @@ -0,0 +1,27 @@
> [...]
> +      cfg.package
> +    ];
> +
> +    services.udev.extraRules = ''
> +      # XPPen PenTablet rules
> +      KERNEL=="uinput",MODE:="0666",OPTIONS+="static_node=uinput"
> +      SUBSYSTEMS=="usb",ATTRS{idVendor}=="28bd",MODE:="0666"
> +    '';

Jeez that's just so much better, didn't know you could do that, so sick. I'll fix it okay sure
