From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mollysocket: init at 1.3.0, nixos/mollysocket: init
Date: Mon, 04 Mar 2024 22:34:02 +0000
Message-ID: <278981.rc1511883849@nixpkgs.nixlore.dev>
In-Reply-To: <278981.patch.078994248a1e@nixpkgs.nixlore.dev>
References: <278981@nixpkgs.nixlore.dev> <278981.patch.078994248a1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278981#discussion_r1511883849
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mollysocket.nix b/nixos/modules/services/misc/mollysocket.nix
> @@ -0,0 +1,105 @@
> [...]
> +            type = types.str;
> +          };
> +
> +          port = mkOption {
> +            default = 8020;
> +            description = mdDoc "Listening port of the web server";
> +            type = types.port;
> +          };

These are not required if MollySocket is run in Air Gapped mode, see https://github.com/mollyim/mollysocket?tab=readme-ov-file#web-server

Edit: I'm actually not sure if this can be omitted, might submit a patch upstream..
