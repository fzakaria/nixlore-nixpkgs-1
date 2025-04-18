From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] olivetin: init at 2025.4.22
Date: Fri, 18 Apr 2025 14:26:13 +0000
Message-ID: <395047.rc2050707044@nixpkgs.nixlore.dev>
In-Reply-To: <395047.patch.965558108f67@nixpkgs.nixlore.dev>
References: <395047@nixpkgs.nixlore.dev> <395047.patch.965558108f67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395047#discussion_r2050707044
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/olivetin.nix b/nixos/modules/services/web-apps/olivetin.nix
> @@ -0,0 +1,152 @@
> [...]
> +          ' config.yaml --rawfile f <(${lib.getExe pkgs.yq} -c . "$CREDENTIALS_DIRECTORY/config-$i.yaml")
> +        done
> +        chmod -w config.yaml
> +      '';
> +
> +      script = ''
> +        ${lib.getExe cfg.package} -configdir /run/olivetin/config
> +      '';

We could move that to ExecStart to avoid the wrapping script
