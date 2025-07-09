From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/modules: add nominatim module and test
Date: Wed, 09 Jul 2025 12:40:23 +0000
Message-ID: <420050.rc2194926122@nixpkgs.nixlore.dev>
In-Reply-To: <420050.patch.5cd09e28ae7d@nixpkgs.nixlore.dev>
References: <420050@nixpkgs.nixlore.dev> <420050.patch.5cd09e28ae7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420050#discussion_r2194926122
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nominatim.nix b/nixos/tests/nominatim.nix
> @@ -0,0 +1,189 @@
> [...]
> +          enableTCPIP = true;
> +          authentication = lib.mkForce ''
> +            local all all            trust
> +            host  all all 0.0.0.0/0  md5
> +            host  all all ::0/0      md5
> +          '';
> +        };
> +        networking.firewall.allowedTCPPorts = [ 5432 ];

Perhaps it would be better to use `database.port` here (and in passwordFile.text).
