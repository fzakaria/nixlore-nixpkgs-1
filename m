From: "pigsinablanket" <pigsinablanket@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zswap: init module
Date: Fri, 25 Apr 2025 06:22:27 +0000
Message-ID: <401335.rc2059630615@nixpkgs.nixlore.dev>
In-Reply-To: <401335.rc2057673900@nixpkgs.nixlore.dev>
References: <401335@nixpkgs.nixlore.dev> <401335.rc2057673900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401335#discussion_r2059630615
X-GitHub-Login: pigsinablanket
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

Using activation scripts makes way more sense than trying to do a one time systemd unit.
