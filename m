From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add option addMimeTypes
Date: Sat, 30 Aug 2025 13:04:33 +0000
Message-ID: <341414.rc2311934067@nixpkgs.nixlore.dev>
In-Reply-To: <341414.patch.014acd08523e@nixpkgs.nixlore.dev>
References: <341414@nixpkgs.nixlore.dev> <341414.patch.014acd08523e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341414#discussion_r2311934067
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -766,6 +776,23 @@ in
> [...]
> +          "application/atom+xml" = [ "atom" ];
> +          "image/jpeg" = [ "jpg" "jpef" ];
> +          "text/css" = [ "css" ];
> +        '';
> +        description = ''
> +          Enabling custom mime types to an existing list {option}`services.nginx.defaultMimeTypes`.
> +          This option does not allow overriding existing mime-types in
> +          {option}`services.nginx.defaultMimeTypes` and may cause duplicate mime-types.

The description needs an update: this behavior can be changed by setting defaultMimeTypes to null.
