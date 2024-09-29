From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloudPackages.whiteboard: init at 1.0.4; nextcloudPackages: update
Date: Sun, 29 Sep 2024 09:36:10 +0000
Message-ID: <342773.rc1779998851@nixpkgs.nixlore.dev>
In-Reply-To: <342773.patch.345a761d1322@nixpkgs.nixlore.dev>
References: <342773@nixpkgs.nixlore.dev> <342773.patch.345a761d1322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342773#discussion_r1779998851
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud-whiteboard-server.nix b/nixos/modules/services/web-apps/nextcloud-whiteboard-server.nix
> @@ -0,0 +1,72 @@
> [...]
> +        {
> +          NEXTCLOUD_URL = "https://nextcloud.example.org";
> +        }
> +      '';
> +    };
> +
> +    secrets = lib.mkOption {
> +      type = with types; listOf path;

This should really be a `str`.

See https://github.com/NixOS/nixpkgs/pull/326306#discussion_r1675992985 for a little bit of context.
