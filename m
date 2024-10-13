From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: init module
Date: Sun, 13 Oct 2024 23:37:15 +0000
Message-ID: <348193.rc1798623931@nixpkgs.nixlore.dev>
In-Reply-To: <348193.rc1798427749@nixpkgs.nixlore.dev>
References: <348193@nixpkgs.nixlore.dev> <348193.rc1798427749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348193#discussion_r1798623931
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/niri.nix b/nixos/modules/programs/wayland/niri.nix
> @@ -0,0 +1,73 @@
> [...]
> +        };
> +
> +        systemd = {
> +          packages = [ cfg.package ];
> +
> +          # Recommended by upstream
> +          # https://github.com/YaLTeR/niri/wiki/Important-Software#authentication-agent
> +          user.services.niri-polkit-agent = lib.mkIf config.security.polkit.enable {

Let me rephrase: it's *almost* a 1:1 copy. We still need to replace the Plasma units with Niri's
