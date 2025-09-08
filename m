From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ente: init modules
Date: Mon, 08 Sep 2025 18:02:52 +0000
Message-ID: <406847.rc2330960813@nixpkgs.nixlore.dev>
In-Reply-To: <406847.rc2330858256@nixpkgs.nixlore.dev>
References: <406847@nixpkgs.nixlore.dev> <406847.rc2330858256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406847#discussion_r2330960813
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ente.nix b/nixos/modules/services/web-apps/ente.nix
> @@ -0,0 +1,362 @@
> [...]
> +        };
> +        groups = mkIf (cfgApi.group == defaultGroup) { ${defaultGroup} = { }; };
> +      };
> +
> +      services.nginx = mkIf cfgApi.nginx.enable {
> +        enable = true;
> +        upstreams.museum = {
> +          servers."localhost:8080" = { };

Unfortunately, [nope :(](https://github.com/ente-io/ente/blob/939ab4398cfb3eec74be50b5c47447761eae0b30/server/cmd/museum/main.go#L809)
