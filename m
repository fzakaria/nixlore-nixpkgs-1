From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/buffyboard: init
Date: Tue, 26 Nov 2024 05:45:24 +0000
Message-ID: <358941.rc1857819524@nixpkgs.nixlore.dev>
In-Reply-To: <358941.rc1857344364@nixpkgs.nixlore.dev>
References: <358941@nixpkgs.nixlore.dev> <358941.rc1857344364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358941#discussion_r1857819524
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/buffyboard.nix b/nixos/modules/services/hardware/buffyboard.nix
> @@ -0,0 +1,122 @@
> [...]
> +# Hence special care is needed if running anything which claims ownership of the display (such as a desktop environment),
> +# to avoid unwanted input events being triggered during normal desktop operation.
> +#
> +# Desktop users are recommended to either:
> +# 1. Stop buffyboard once your DE is started.
> +#   e.g. `services.buffyboard.unitConfig.Conflicts = [ "my-de.service" ];`
> +# 2. Configure your DE to ignore input events from buffyboard (product-id=25209; vendor-id=26214; name=rd)
> +#   e.g. `echo 'input "26214:25209:rd" events disabled' > ~/.config/sway/config`

There's not much of a standard for DE's. In fact, pmOS does not use buffyboard outside of tty and since they're quite niche they have the freedom to fiddle with DE's a bit
