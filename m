From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/archtika: init at 1.0.1
Date: Wed, 29 Jan 2025 17:49:11 +0000
Message-ID: <365218.rc1934332007@nixpkgs.nixlore.dev>
In-Reply-To: <365218.patch.5f7664a53b51@nixpkgs.nixlore.dev>
References: <365218@nixpkgs.nixlore.dev> <365218.patch.5f7664a53b51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365218#discussion_r1934332007
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/archtika.nix b/nixos/modules/services/web-apps/archtika.nix
> @@ -0,0 +1,317 @@
> [...]
> +          host    all    all    ::1/128         trust
> +          local   all    all                    trust
> +        '';
> +        extensions = ps: with ps; [ pgjwt ];
> +      };
> +
> +      systemd.services.postgresql = {
> +        path = builtins.attrValues {

Just use with pkgs; [ coreutils gnutar ]

Also isn't coreutils in path here by default?
