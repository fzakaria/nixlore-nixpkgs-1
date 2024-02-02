From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] xppen: init package with nixos module
Date: Fri, 02 Feb 2024 00:55:53 +0000
Message-ID: <285660.rc1475388008@nixpkgs.nixlore.dev>
In-Reply-To: <285660.rc1475364096@nixpkgs.nixlore.dev>
References: <285660@nixpkgs.nixlore.dev> <285660.rc1475364096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285660#discussion_r1475388008
X-GitHub-Login: h7x4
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

It doesn't automatically activate them unfortunately, you'll still need the module for that. But other people using nixpkgs for non-nixos systems will benefit from having these sorts of files available. Exactly how they use nixpkgs, and how they install these files is up to them.

If you install it in something like `$out/lib/udev.d/rules/50-xppen.rules`, this can be rewritten as:

```suggestion
    services.udev.packages = [ cfg.package ];
```
