From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: init module
Date: Sun, 13 Oct 2024 23:07:24 +0000
Message-ID: <348193.rc1798615702@nixpkgs.nixlore.dev>
In-Reply-To: <348193.rc1798427749@nixpkgs.nixlore.dev>
References: <348193@nixpkgs.nixlore.dev> <348193.rc1798427749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348193#discussion_r1798615702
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

> is this really suitable for nixpkgs?

Considering this is actually a 1:1 copy of `${pkgs.polkit-kde-agent}/lib/systemd/user/plasma-polkit-agent.service`, I'd assume so

> Are you confident that this works smoothly?

I can use `pkexec` and `run0` just fine. This should work the same as it does in the Plasma module
