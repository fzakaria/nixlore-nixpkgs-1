From: "kingarrrt" <kingarrrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmscon: configure keymap from xserver xkb config
Date: Sat, 29 Jun 2024 20:53:39 +0000
Message-ID: <271914.rc1659975492@nixpkgs.nixlore.dev>
In-Reply-To: <271914.rc1637145473@nixpkgs.nixlore.dev>
References: <271914@nixpkgs.nixlore.dev> <271914.rc1637145473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271914#discussion_r1659975492
X-GitHub-Login: kingarrrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/ttys/kmscon.nix b/nixos/modules/services/ttys/kmscon.nix
> @@ -101,11 +109,20 @@ in {
> [...]
> -    services.kmscon.extraConfig =
> +    services.kmscon.extraConfig = lib.optionalString cfg.useXkbConfig (
> +      with config.services.xserver; ''
> +        xkb-model=${xkbModel}
> +        xkb-layout=${layout}
> +        xkb-options=${xkbOptions}
> +      '' + lib.optionalString (xkbVariant != "") ''
> +        xkb-variant=${xkbVariant}

updated per your suggestion
