From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docuseal: init at 2.1.7
Date: Tue, 14 Nov 2023 22:17:44 +0000
Message-ID: <266880.rc1393375096@nixpkgs.nixlore.dev>
In-Reply-To: <266880.patch.cf594a3b838f@nixpkgs.nixlore.dev>
References: <266880@nixpkgs.nixlore.dev> <266880.patch.cf594a3b838f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266880#discussion_r1393375096
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/docuseal.nix b/nixos/modules/services/web-apps/docuseal.nix
> @@ -0,0 +1,174 @@
> [...]
> +        AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
> +        CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
> +      };
> +    };
> +
> +    systemd.tmpfiles.rules = [
> +      "d '/var/lib/docuseal' - ${cfg.user} ${cfg.group} - -"
> +    ];

Same question as `user`/`group`.

The state directory is automatically created with the correct permissions by `systemd`, no need to use `tmpfiles`.
