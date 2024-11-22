From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/omnom: init module
Date: Fri, 22 Nov 2024 15:16:11 +0000
Message-ID: <357830.rc1854077023@nixpkgs.nixlore.dev>
In-Reply-To: <357830.rc1853772161@nixpkgs.nixlore.dev>
References: <357830@nixpkgs.nixlore.dev> <357830.rc1853772161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357830#discussion_r1854077023
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/omnom.nix b/nixos/modules/services/misc/omnom.nix
> @@ -0,0 +1,182 @@
> [...]
> +        "systemd-tmpfiles-setup.service"
> +      ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      # These need to be present in the working directory
> +      preStart = ''
> +        for dir in templates; do
> +          rsync -a --chmod=u=rwX,go=rX "${cfg.package}/share/$dir" "${cfg.dataDir}/"

Indeed we can and it's honestly better this way.
