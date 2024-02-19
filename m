From: "kylechui" <kylechui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/logiops: init
Date: Mon, 19 Feb 2024 00:17:46 +0000
Message-ID: <287399.rc1493884363@nixpkgs.nixlore.dev>
In-Reply-To: <287399.rc1493868536@nixpkgs.nixlore.dev>
References: <287399@nixpkgs.nixlore.dev> <287399.rc1493868536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287399#discussion_r1493884363
X-GitHub-Login: kylechui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/logiops.nix b/nixos/modules/services/hardware/logiops.nix
> @@ -0,0 +1,77 @@
> [...]
> +      };
> +    };
> +
> +    # Add a `udev` rule to restart `logiops` when the mouse is connected
> +    # https://github.com/PixlOne/logiops/issues/239#issuecomment-1044122412
> +    services.udev.extraRules = ''
> +      ACTION=="add", SUBSYSTEM=="input", ATTRS{id/vendor}=="046d", RUN{program}="${pkgs.systemd}/bin/systemctl --no-block restart logiops.service"
> +    '';

It just happened to be the latest version and I didn't look into it too much; I tried `v0.3.3` and it seemed to work for myself with this `udev` rule in place.
