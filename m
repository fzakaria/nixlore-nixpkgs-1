From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Allow disabling initial admin user creation on Nextcloud >= 32
Date: Fri, 05 Sep 2025 09:42:44 +0000
Message-ID: <418378.rc2324615036@nixpkgs.nixlore.dev>
In-Reply-To: <418378.rc2324471782@nixpkgs.nixlore.dev>
References: <418378@nixpkgs.nixlore.dev> <418378.rc2324471782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418378#discussion_r2324615036
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -1124,6 +1124,26 @@ in
> [...]
> +          {
> +            assertion = cfg.config.adminuser != null || cfg.config.adminpassFile == null;
> +            message = ''
> +              If `services.nextcloud.config.adminuser` is null, `services.nextcloud.config.adminpassFile` must be null as well in order to disable initial admin user creation.
> +            '';
> +          }
> +          {
> +            assertion = cfg.config.adminpassFile != null || cfg.config.adminuser == null;

Yes, but this way the error messages are a bit better. I can change it though, as it might be easier to read the code that way :woman_shrugging:
