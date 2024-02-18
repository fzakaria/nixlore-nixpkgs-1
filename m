From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/logiops: init
Date: Sun, 18 Feb 2024 22:53:16 +0000
Message-ID: <287399.rc1493868536@nixpkgs.nixlore.dev>
In-Reply-To: <287399.patch.14d265d20e3d@nixpkgs.nixlore.dev>
References: <287399@nixpkgs.nixlore.dev> <287399.patch.14d265d20e3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287399#discussion_r1493868536
X-GitHub-Login: ckiee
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

Root comment stuff aside, why v0.3.3? It's deeply broken (& project hasn't been touched in 7 months), [I've bisected it before](https://github.com/PixlOne/logiops/issues/409). And you mean `try-restart`.
