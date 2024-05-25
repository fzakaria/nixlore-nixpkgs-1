From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/alist: init module
Date: Sat, 25 May 2024 17:52:33 +0000
Message-ID: <309156.rc1614790976@nixpkgs.nixlore.dev>
In-Reply-To: <309156.patch.cd6a977aee83@nixpkgs.nixlore.dev>
References: <309156@nixpkgs.nixlore.dev> <309156.patch.cd6a977aee83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309156#discussion_r1614790976
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/alist.nix b/nixos/modules/services/web-apps/alist.nix
> @@ -0,0 +1,307 @@
> [...]
> +                type = lib.types.ints.between (-1) 65535;
> +                default = 5244;
> +                description = ''
> +                  The http port to listen on, default `5244`, if you want to disable http, set it to `-1`
> +                '';
> +              };
> +              https_port = lib.mkOption {
> +                type = lib.types.ints.between (-1) 65535;

Is 0 allowed?

We should probably use the enum type with -1 and the ports type.
