From: "3JlOy-PYCCKUi" <3JlOy-PYCCKUi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] torrentstream: init at 1.0.1.6
Date: Wed, 18 Oct 2023 01:12:27 +0000
Message-ID: <261745.rc1362975204@nixpkgs.nixlore.dev>
In-Reply-To: <261745.rc1362968453@nixpkgs.nixlore.dev>
References: <261745@nixpkgs.nixlore.dev> <261745.rc1362968453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261745#discussion_r1362975204
X-GitHub-Login: 3JlOy-PYCCKUi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/torrentstream.nix b/nixos/modules/services/torrent/torrentstream.nix
> @@ -0,0 +1,72 @@
> [...]
> +      };
> +    };
> +    networking.firewall = lib.mkIf cfg.openFirewall {
> +      allowedTCPPorts = [ cfg.port ];
> +    };
> +    systemd.tmpfiles.rules = [
> +      "d '${dataDir}' 0770 torrentstream torrentstream"
> +    ];

I didn't specify cleanup-age, so I believe systemd-tmpfiles only creates this directory if it is missing
