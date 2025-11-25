From: "igor-ramazanov" <igor-ramazanov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/headplane: init module, 0.6.1
Date: Tue, 25 Nov 2025 23:09:00 +0000
Message-ID: <398667.rc2561858816@nixpkgs.nixlore.dev>
In-Reply-To: <398667.rc2047061049@nixpkgs.nixlore.dev>
References: <398667@nixpkgs.nixlore.dev> <398667.rc2047061049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398667#discussion_r2561858816
X-GitHub-Login: igor-ramazanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headplane.nix b/nixos/modules/services/networking/headplane.nix
> @@ -0,0 +1,108 @@
> [...]
> +      };
> +    };
> +
> +    systemd.services.headplane = {
> +      description = "Headscale Web UI";
> +
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "headscale.service" ];

Is it really necessary if `headplane` module already has `after = [ "network-online.target" ]`, since it's a transitive dependency?
