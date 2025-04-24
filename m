From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zswap: init module
Date: Thu, 24 Apr 2025 06:53:38 +0000
Message-ID: <401335.rc2057673900@nixpkgs.nixlore.dev>
In-Reply-To: <401335.patch.b95f57c70e7b@nixpkgs.nixlore.dev>
References: <401335@nixpkgs.nixlore.dev> <401335.patch.b95f57c70e7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401335#discussion_r2057673900
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/zswap.nix b/nixos/modules/config/zswap.nix
> @@ -0,0 +1,120 @@
> [...]
> +      after = [ "local-fs.target" ];
> +      serviceConfig = {
> +        Type = "oneshot";
> +        ExecStart = "${pkgs.writeShellScript "zswap-disable" ''
> +          echo N > /sys/module/zswap/parameters/enabled
> +        ''}";
> +      };
> +    };

Are you sure this won't activate on boot instead of shutdown? (tbf, I don't quite know how to set this up with Systemd, so explain me this)
